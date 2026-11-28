package main

import (
	_ "github.com/go-sql-driver/mysql"
	"log"
	"moodle/backend/database"
)

func main() {
	db_des := database.GET_DB_DES()

	db, err := database.OpenDB(db_des)
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()

	if err := db.Ping(); err != nil {
		log.Fatal("could not reach to db connection")
	}
	log.Println("connected to MySQL")

	if err := database.RunMigrations(db); err != nil {
		log.Fatal(err)
	}
}
