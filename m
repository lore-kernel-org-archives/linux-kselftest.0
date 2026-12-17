Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530758;
	b=OEWt/JrCUF4hCsa0EiVn77EER8S3iuo321ff7NQpIn0CMwG97ZATUWy7B6OeAi3pAFaM
	 ovkb/WdZ5vcjRiT+v1HxuWMPx2MbBOBz2QRycp63kI6DvsTkoqt6bGgWFaWmh7C7z1Jat
	 1XQDV5h0yIfifQNmb7GvdCEV9OJeAb8QUvEQhwva/O0YX4U24s5rShBoPDNBgZA1y/uBN
	 ggoWxNia4scF7wWpQxMxt2SCEo7yA33nu//CuZyPpwa6GeQAa7a2oofDGUZAO7kMSFutl
	 z3Je4+pAIwJXy+TOD165w7ZXoSDpw5PJxKkXevY68g8d0suNfHPCNqCG90gc3SSMlDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
	b=FvDI6BQ6tlez663mfHa0WEu11fST9hpBN2Au/xiHOGQftQGK13NdXDjGPqnGsAI1Ca6L
	 x668r2jlUjyt3bBHw6sEQgTdWp7SIoRcqZbkRDk/yvEow/I5bAgjJ+NRVl1S7vCkzyEWn
	 ijhhk5+4SqTrF1RBMytGcGfRl66Aet8GhItkTvZX3O0UvQIJc+p3tCqsT21bWpTPOenI6
	 gMNHshSAxNbJOFDMrXweMbpASrGcaPnSfBg4NDtty2fPhs6YislC6OgtVKqjuAjk6PFf9
	 VFRo2xSVk0SPrm8tc2vQxT7m5fNrzWvS/cj4Om4jKZDK1d1JCe2fseMVAMrPNU0WEOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FD9606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FD9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KXzXT6GW
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560369c1dbbso3171cf.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530757; cv=none;
        d=google.com; s=arc-20260327;
        b=R1rT9rkc3HAqDHtDz9iEWAmLgE4YGcge6BvaGQQI8NEqg/g6tCQmGIEwzOTEdNX/l9
         YeODBcCHUDwZvxXxbJTkQ/8OH6WINxHy2NA0DpCQvOcArfgO1aNwo4TfBDMqVE4X+DzJ
         2jTH1yoa+LseMtCTsRMsOEcU6Ncm+na4LygpubNwO+/Hhej1Q9hzk4BNip9CPExf0XP4
         j7a4oP/qUkPSU0GbpNqHpgpXP8wNCe7ESp2Z+0vds8pERVoMILbu/roNeyUxnJdRsaMD
         mdcGNXBGX8I4I2R75ktEgYBaFU3EFDgZxmk0+nu3l4jpBjbymO/Czt6UWIkyooFuFPCf
         46Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        fh=Bx1OLwIzMwtqW5ck/f4LnisMisSwJPnjg3eEeSTgfOY=;
        b=nUMJl9IylFfhBusizIINWB8ve8ShVvVtdlWCdnp+uKaEx7Ldo9mUE4vqvOPQIEiK+Q
         JC7vHkDgWToTzaVEVItN52jFBaeZHn82ZxC9qmiGnz9aM6+nLiHsyYWnPbTTZ+SQOaRz
         DgiRMO1LVCC6u1TQS8irKyaQw4Rl31T068yoVKRRXyD/R4eqeNbtaPdPVjyuIUwG0Z0/
         ngpvlUbF3/p1dJjZRgkohO4mGzVdgsu8vPyOvIc3SVl+me4FU9NEYC9sUoFuZMQO15e8
         YDOFTcUyumyJQy5NKU76ZxF3UXpQFtRP8mTk3YozgyNlyG7wNZwyynWBk40umGN3pQtl
         X2Hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797530757; x=1798135557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=KXzXT6GWTZzpOEuJ2rtd0v1JH7NovUCB5RAC5CYFvXtRkZAnXWSUZUtegyaC48YuRk
         EIpzNW+9umsXzftYSs9QysIxybeGCv83O2X8ljPLXZQL00bFsmXHiZoBkAXmjzGZaKqh
         7Qw7Etytkyppi5h3vDds8vWfpGz93KtFniPQ/tk9ejLIch5ohuGpD7+rxCz4P6s5yJ24
         15lBIAs7JUTKWpffe7+otCto9udakpZswTPNQuc+HU7XlSyc6xhZ72GI6l2o+yiVarsb
         vP8jwHUNL10cg3aZKp+wknY+fywZdtD8M4JKXg1yV0W8f2HwFKdAZ5a75Wlv5MPoidSV
         Hwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530757; x=1798135557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7zm67f3jUz24/roys+4WpcD9JHD1m2XEz8oLRMbaTk=;
        b=1covJHtXjW4W7J56fUJd3QagUUyLm4uv8/vZjAY/b7fI8tEwc96n7mvaPYTBXmk+NS
         Nn0xuPks1+vwCSOpie4h9rvVUT1xzjNJJni0ESkOfmlw1U+6O/bSbbAz6mdgd8f+QEiS
         xl4zwmyrqrQkOIe53azw92+fmxJ+Hqv2Tqi0Qsu9MKmC9Z0vrSBtltQvB//RGn5Bl+rb
         OTpUyb0Ic1wAI3uvYwd0YXnHbTQHrmaq8zQRveBVFGgsjMUXIl+KcPxaJQmkO40ovbf6
         TNads4i4gOEL/nzu5hIvk8LyEKvi7iwLjaOPGhTvWAFHM+JOQWbIEr0W//ZKPTk2N6Qr
         mZ4g==
X-Forwarded-Encrypted: i=1; AL+hErFvFrug/Hk4Gsco3vI8xI56ssElOcJsGWhblJWZXsiiwFGCv1XAR++pM8vG2RCwg/uT1fCQ7ohdcAtIPXOuBiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+q/f9H3pReYyoojLncSY9UqITFLeXm57JvkNFVGfGYd2KSfbk
	ipfWPwWFOv6p+AL8CsGMFh14JOTblS9CaoGAf1h3OdLbEALeLBIEKDMySXmYRUeYaTOkmCXo5QT
	eKdzzhchO017YrKrugpzAwQTcPHmdMxw833iCRRpL
X-Gm-Gg: AZFdTZeF1Qy4gx8dNzHJCpDIeMo7bf4RAuk65tm1dlzoxu5Vh9aVLcY1rmX6BP/j25a
	qONaobbNoRko3jYEV+sBOdjbSTBvI0cPVmldmqMEztau1jzkZsGlxHLUqflja93vpqx4v3hAywD
	JRLVbQaUIz+IIeyOHhFlhej7SvsNgwIUj/HBVgb49ZOKAWB4OX4ek6I6KhpC/iyWlfzKblgkAIU
	4pU/Ewa6s037IDnAQfcnTIJk7f0W63vfsa5DUoshdQGBBwKx38ApZlQJPFIiP8xeEUbq77eZvuA
	5EhRIno2hguLQlY1nPn+7GcF2wlK0hSDSbt0HxRUDYQxodWn28KRVyzlSg9Wo2asnjVyVKREvSN
	OcodJrRMSIxNq6iBcZTTJEpKI8MWBYzBpGvH+tRFnjnvOfv92rempk/BMbkkk67lgD63ItMBl1z
	lDELxy/+lAK3cd
X-Received: by 2002:a05:622b:3cb:10b0:531:282:6560 with SMTP id
 d75a77b69052e-5605aa5c4f6mr1627751cf.15.1797530756333; Thu, 17 Dec 2026
 10:05:56 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
 <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
 <ayOpryzAxxqZVnWa@J2N7QTR9R3.cambridge.arm.com> <20261217085607.24ae69f8@gandalf.local.home>
 <20261217105937.13df4392@gandalf.local.home>
In-Reply-To: <20261217105937.13df4392@gandalf.local.home>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 10:05:44 -0800
X-Gm-Features: Aa3M54oF9UaPOV2K_ILjc_RhiGFdV9-zZLFpET_u2QDRhJ883n39BTmCWUeo7Ew
Message-ID: <CAP-5=fUD1XVa8s2i5pBSm+n1cjV5cLormcvBYUnUxvazK6PxFw@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, jremus@linux.ibm.com, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:59=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org=
> wrote:
>
> On Thu, 17 Dec 2026 08:56:07 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ian,
> >
> > If you do have changes before Christmas, I'd like you to send another
> > revision. But perhaps trim the Cc list.
>
> If you want, just send them to LKML and linux-trace-kernel@vger.kernel.or=
g
> and leave off everyone else to not bother them. That way they will still =
get
> reviewed by sashiko and I'll have easy access to them via patchwork.
>
> I'm surprised that the x86 mailing list doesn't have a patchwork componen=
t.
> Well, I'm not really surprised, as I know the x86 maintainers hate web
> interfaces ;-)
>
> But what is really nice about patchwork, is that it only displays the las=
t
> version, so if someone does send 10 versions in one day, only the last on=
e
> is displayed. Hence, I'm more immune to the multi-sends than others are. =
:-)

Ack. I will drop everything other than linux-trace-kernel@ and
linux-perf-users@. Often times it is hard to know which exact list
someone is subscribed to when they complain about volume. I'm not
trying to flood anyone's inbox and care more about the content of the
patches than their delivery mechanism.

Thanks,
Ian

> -- Steve
