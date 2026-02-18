package org.dao.profesor;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.modelo.profesor.Profesor;

import com.googlecode.s2hibernate.struts2.plugin.annotations.SessionTarget;
import com.googlecode.s2hibernate.struts2.plugin.annotations.TransactionTarget;

public class DaoProfesor {
	
	@SessionTarget // Session, SessionFactory
	private Session session;

	@TransactionTarget // commit(guarda), rollback(deshace)
	private Transaction transaction;

	public void addProfesor(Profesor profesor) {
		try {
			session.save(profesor);
		} catch (Exception e) {
			System.out.println("Exception:" + e.getMessage());
			transaction.rollback();
		}
	}

}
