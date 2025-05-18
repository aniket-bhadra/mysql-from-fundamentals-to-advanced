//get distinct salaries
db.employees.aggregate([
  {
    $project: {
      _id: 0,
      salary: 1,
    },
  },
  {
    $group: {
      _id: "$salary",
    },
  },
]);

//find the nth highest salary
db.employees.aggregate([
  {
    $project: {
      _id: 0,
      firstName: 1,
      lastName: 1,
      department: 1,
      salary: 1,
    },
  },
  {
    $sort: {
      salary: -1,
    },
  },
  {
    $skip: 0, //n-1
  },
  {
    $limit: 1,
  },
]);

db.employees.aggregate([
  {
    $setWindowFields: {
      sortBy: { salary: -1 },
      output: {
        rank: { $rank: {} },
      },
    },
  },
  {
    $match: {
      rank: 2,
    },
  },
  {
    $project: {
      _id: 0,
      firstName: 1,
      lastName: 1,
      department: 1,
      salary: 1,
      rank: 1,
    },
  },
]);

db.employees.aggregate([
  {
    $setWindowFields: {
      sortBy: { salary: -1 },
      output: {
        rank: {
          $denseRank: {},
        },
      },
    },
  },
  {
    $match: {
      rank: 1,
    },
  },
]);

db.employees.aggregate([
  {
    $setWindowFields: {
      partitionBy: "$dept",
      sortBy: { salary: -1 },
      output: {
        rank: { $denseRank: {} },
      },
    },
  },
]);
//  Find departments **where salaries are duplicated**.
db.employees.aggregate([
  {
    $group: {
      _id: { department: "$department", salary: "$salary" },
      total: { $sum: 1 },
    },
  },
  {
    $match: {
      total: { $gt: 1 },
    },
  },
]);
// Find departments **where all salaries are unique**.

db.employees.aggregate([
  {
    $group: {
      _id: "$department",
      total: { $sum: 1 },
      uniques: {
        $addToSet: "$salary",
      },
    },
  },
  {
    $addFields: {
      uniquesSize: {
        $size: "$uniques",
      },
    },
  },
  {
    $match: {
      $expr: {
        $eq: ["$uniquesSize", "$total"],
      },
    },
  },
]);
