// MongoDB: filtering Yelp business documents
// bcis5420_ice_mongo DB

// 1.  Find businesses with at least 500 reviews (i.e., review_count is
// greater than or equal to 500)

db.collection.find({
review_count: {
$gte: 500
}
})

// 2.   Find businesses from city Austin (i.e., "city" : "Austin") with a
// stars (i.e., "stars") value greater than 4.5

db.collection.find({
$and: [
{
city: {
$eq: "Austin"
}
},
{
stars: {
$gt: 4.5
}
}
]
})

// 3.  Find businesses with stars (i.e., "stars") value as 4

db.collection.find({
stars: {
$eq: 4
}

// 4.  Find businesses with stars value as 4 and review_count less than 126

db.collection.find({
$and: [
{
stars: {
$eq: 4
}
},
{
review_count: {
$lt: 126
}
}
]
})
