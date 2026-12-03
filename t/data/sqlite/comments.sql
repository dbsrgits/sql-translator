-- table comment 1
-- table comment 2
-- table comment 3
create table person (
  -- field comment 1
  -- field comment 2
    person_id INTEGER PRIMARY KEY AUTOINCREMENT
    -- column comment 1
  , 'name' varchar(20) not null -- column comment 2
  , 'age' integer /* column comment 3 */
  , weight double(11,2)
  , iq tinyint default '0'
  , description text
);

create unique index u_name on person (name);

create table pet (
  "pet_id" int,
  "person_id" int references person (person_id),
  "name" varchar(30),
  "age" int,
  check ( age < 100 ),
  primary key (pet_id, person_id)
);

create trigger pet_trig after insert on pet
  begin
    update pet set name=name;
  end
;

create view person_pet as
  select pr.person_id, pr.name as person_name, pt.name as pet_name
  from   person pr, pet pt
  where  person.person_id=pet.pet_id
;
