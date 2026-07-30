package com.univ.controller;

import java.util.Properties;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import com.univ.pojo.Candidate;
import com.univ.pojo.Voter;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

@Component
public class MailSender {

    @Value("${mail.username}")
    private String fromEmail;

    @Value("${mail.password}")
    private String pass;

    // ================= VOTER MAIL =================

    public void sendMail(
            Voter v,
            String subject,
            String text) {

        try {

            Session session = createSession();

            Message message =
                    new MimeMessage(session);

            message.setFrom(
                    new InternetAddress(fromEmail)
            );

            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(v.getEmail())
            );

            message.setSubject(subject);

            message.setContent(
                    text,
                    "text/html; charset=UTF-8"
            );

            Transport.send(message);

            System.out.println(
                    "Voter mail sent successfully!"
            );

        } catch (Exception e) {

            e.printStackTrace();

            throw new RuntimeException(
                    "Mail sending failed"
            );
        }
    }

    // ================= CANDIDATE MAIL =================

    public void sendMail(
            Candidate c,
            String subject,
            String text) {

        try {

            Session session = createSession();

            Message message =
                    new MimeMessage(session);

            message.setFrom(
                    new InternetAddress(fromEmail)
            );

            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(c.getEmail())
            );

            message.setSubject(subject);

            message.setContent(
                    text,
                    "text/html; charset=UTF-8"
            );

            Transport.send(message);

            System.out.println(
                    "Candidate mail sent successfully!"
            );

        } catch (Exception e) {

            e.printStackTrace();

            throw new RuntimeException(
                    "Mail sending failed"
            );
        }
    }

    // ================= SESSION =================

    private Session createSession() {

        Properties props = new Properties();

        props.put(
                "mail.smtp.host",
                "smtp.gmail.com"
        );

        props.put(
                "mail.smtp.port",
                "587"
        );

        props.put(
                "mail.smtp.auth",
                "true"
        );

        props.put(
                "mail.smtp.starttls.enable",
                "true"
        );

        return Session.getInstance(
                props,

                new Authenticator() {

                    protected PasswordAuthentication
                    getPasswordAuthentication() {

                        return new PasswordAuthentication(
                                fromEmail,
                                pass
                        );
                    }
                }
        );
    }
}