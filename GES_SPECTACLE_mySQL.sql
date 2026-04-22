/*==============================================================*/
/* Nom de SGBD :  MySQL 5.0                                     */
/* Date de création :  19/04/2024 14:57:59                      */
/*==============================================================*/


drop table if exists ASSOCIATION_5;

drop table if exists BILLETS;

drop table if exists POINTS_DE_VENTE;

drop table if exists REPRESENTATIONS;

drop table if exists SALLE;

drop table if exists SPECTACLES;

drop table if exists SPECTATEURS;

drop table if exists TARIFACTIONS;

/*==============================================================*/
/* Table : ASSOCIATION_5                                        */
/*==============================================================*/
create table ASSOCIATION_5
(
   CODE_BILLET          varchar(4) not null,
   NUM_SPECTATEUR       int not null,
   primary key (CODE_BILLET, NUM_SPECTATEUR)
);

/*==============================================================*/
/* Table : BILLETS                                              */
/*==============================================================*/
create table BILLETS
(
   CODE_BILLET          varchar(4) not null,
   NUM_REPRESENT        int not null,
   NUM_POINT_VENTE      int not null,
   CODE_TARIF           varchar(5) not null,
   primary key (CODE_BILLET)
);

/*==============================================================*/
/* Table : POINTS_DE_VENTE                                      */
/*==============================================================*/
create table POINTS_DE_VENTE
(
   NUM_POINT_VENTE      int not null,
   NOM                  varchar(30) not null,
   NUM_TELEPHONE        varchar(15) not null,
   primary key (NUM_POINT_VENTE)
);

/*==============================================================*/
/* Table : REPRESENTATIONS                                      */
/*==============================================================*/
create table REPRESENTATIONS
(
   NUM_REPRESENT        int not null auto_increment,
   NUM_SALLE            int not null,
   CODE_SPECT           varchar(5) not null,
   DATE_REPRESENT       date,
   HEURE_SEANCE         time,
   primary key (NUM_REPRESENT)
);

/*==============================================================*/
/* Table : SALLE                                                */
/*==============================================================*/
create table SALLE
(
   NUM_SALLE            int not null auto_increment,
   CAPACITE_SALLE       int,
   TYPE_SALLE           varchar(100),
   primary key (NUM_SALLE)
);

/*==============================================================*/
/* Table : SPECTACLES                                           */
/*==============================================================*/
create table SPECTACLES
(
   CODE_SPECT           varchar(5) not null,
   LIBELLE_SPECT        varchar(150),
   DESCRIPTION_SPECT    varchar(255),
   GENRE_SPECT          varchar(150),
   primary key (CODE_SPECT)
);

/*==============================================================*/
/* Table : SPECTATEURS                                          */
/*==============================================================*/
create table SPECTATEURS
(
   NUM_SPECTATEUR       int not null auto_increment,
   NOM_SPECTATEUR       varchar(30),
   PRENOM_SPECTATEUR    varchar(70),
   RUE_SPECTATEUR       varchar(255),
   GENRE                varchar(20),
   VILLE_SPECTATEUR     varchar(255),
   AGE                  int,
   primary key (NUM_SPECTATEUR)
);

/*==============================================================*/
/* Table : TARIFACTIONS                                         */
/*==============================================================*/
create table TARIFACTIONS
(
   CODE_TARIF           varchar(5) not null,
   NUM_REPRESENT        int,
   LIBELLE_TARIF        varchar(100),
   primary key (CODE_TARIF)
);

alter table ASSOCIATION_5 add constraint FK_ASSOCIATION_5 foreign key (CODE_BILLET)
      references BILLETS (CODE_BILLET) on delete restrict on update restrict;

alter table ASSOCIATION_5 add constraint FK_ASSOCIATION_6 foreign key (NUM_SPECTATEUR)
      references SPECTATEURS (NUM_SPECTATEUR) on delete restrict on update restrict;

alter table BILLETS add constraint FK_ASSOCIATION_10 foreign key (CODE_TARIF)
      references TARIFACTIONS (CODE_TARIF) on delete restrict on update restrict;

alter table BILLETS add constraint FK_ASSOCIATION_9 foreign key (NUM_POINT_VENTE)
      references POINTS_DE_VENTE (NUM_POINT_VENTE) on delete restrict on update restrict;

alter table BILLETS add constraint FK_COMPRENDRE foreign key (NUM_REPRESENT)
      references REPRESENTATIONS (NUM_REPRESENT) on delete restrict on update restrict;

alter table REPRESENTATIONS add constraint FK_ASSOCIATION_7 foreign key (NUM_SALLE)
      references SALLE (NUM_SALLE) on delete restrict on update restrict;

alter table REPRESENTATIONS add constraint FK_AVOIR foreign key (CODE_SPECT)
      references SPECTACLES (CODE_SPECT) on delete restrict on update restrict;

alter table TARIFACTIONS add constraint FK_ASSOCIATION_8 foreign key (NUM_REPRESENT)
      references REPRESENTATIONS (NUM_REPRESENT) on delete restrict on update restrict;

