Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797487205;
	b=rjK4Tbbrv0Zdcyb6wmfi4YFqTvIQZp3BuP/6EMSVmZNRbFYpeX2CCtXaPLx8eY70tusx
	 zF3rlx+rA+xoFxxhTf5tt8xKl9MFpWuPu1BXPLNf1f47iBkA1Vmid9ixgUx98lK+Ufs9j
	 B336CMKQ6qFettHuemAjUSJe+oQHRJm22q528K+VOobfQcLY1cVJovLkduLB3tDDZLIe7
	 rN9ixXuaQWr1v/RMKKycZAcoQ08kUHyta8JWqBw02m7Opo8p4tpOFBELiw59AQrKce6wI
	 BRf72hL5wJ9ul5XOAA79SuSn3vN2VFRqIrtboyuZEULBtZakhzbgWmwbHqQjpiJdHZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
	b=N+JLyDHkJvd4+qnb7D5xyvDz/ZN4eoCrAj2zt/Jnggs05yGrND91saxLw8VilFtirTYB
	 dLGyk7aQfsPwUt+B7Bp/WhVIJvgdegLLXjJB0ZHkVn3yly231SWJ8V1305gSP/jd5JNBJ
	 4jph728rydsUmxEwNs9wkVtBgoY8lgq79fGjj8JrRS4BRufq3JSjWnnUCfmAwFh7NeRoV
	 /pQaRwzMtQYdYBldxqzzgsR8StVfsBVUZoEFeJOgtmJGFGHzsOWvF1tW4AmA06PDgsr8Q
	 8CEN9rRgHFgG2eXOO3abaCLygibLZK6PgWab8qknjwTGUNstrCnRgyAFBEZvpWBbq7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb;
	arc=fail smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF83606A322
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 06:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560369c1dbbso180301cf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=D0Zr7p0zsfIQl3DDY8zl3y45PJUyfUNtdvLJi6ebEwxaeudL23EOZJgyFcqtVpKGhp
         A1Kzuh427nhoMurHgukFbs6Xg1LBxWyVy3BsP21OrZ0Z4p+Io3Smfp9l1jWCD1BBfveX
         /zFxQSi9YDYYhi+CSSoZFOBy5vU4N3DEdmtV655imWYEWGq0Ahr6CAHSTbBv88bQe+TF
         zj3P+Koj0FqftuptQiYMeXQYkVLwJsJTUuGYDh7ODsqvq0BRdTmBY5kL+q+3LY6YQqse
         pgY4XtVkMBUtk99bFLEA+cfTKkuBhYY6vGdoADn7Pzj49zdyQRZJqym5pv1lVD4435I0
         0L1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=SWCU7/usyTxQjwC5Xhgro2IhFpmRuLwthWnfDkao0ik=;
        b=rxTwgcxWCL4CV61xVgZ9VZUMCOHIHPlaLVg8bAlTuqgO2xzu1x8FvXROkekBHeGKDh
         8eDWkiYVWAaGFATj5DOftTiBPq2t+wGB1Oc2S5/zK+QGnP2ZsDL7lR15LwJsZ/VftOEN
         bUjXuC9rRsXotug25eng2K1fj3d+X0tBpnBNs0xkLZfQPhDbqIPESlCLXar2nLAa61f1
         jUBb5ddPeC/iRT71gO/O8ZevdrcdodgfIB8tYrsCGOLIJIyJZ3X89xEP+AReWsc5Cmfz
         +bwMDvvYjKL3lfT/5M9cgF8+0e273d+sOK9dGErrx2BgPYpBo5feTeSFL0AVaOGEmGtR
         v5uA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=n+jPJRJb5qw+IFVyyNJwGypjHAeGLIECx/fW1mDG+hw3KWA0EPO4YKb2GO8bzFCysJ
         9ejFmQY5E8MIzX0Wh28nUB+lHozPY9hJPsilWjNOqZmI0HgZ7b4rKNMcEG5S294jus71
         /rVBMRkHXf2/tvkZH8iytS3pf+gIxrLfshBLcWkXxcRIBbqns88Snhi6/7mHYwDAR3Cl
         EotqGkkAZq8MAtU7DGnYD/MXr6kotPDjdmMelYAGXXEVYS57NyCsZu3Apj/3zx/KxgCu
         XX/s8VxXTm1MTPayM4SWh/FeZa7kJGzZ5P+yC0FkGtlFh8erV5LNQRY+jenq3ZOzuxeL
         wTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=AXbglYqk/uBFwEhRMZ/YE/VOBC7wg+Z+GRE1dS3gH2R6n2MeScChoT5TsBQltu3Y7H
         ACiebSvEicQ1ts5VkCc8wSJDRv89nFqZi7ogVWVenXw+CdFC3enBauSyxmTd2RvSBF94
         3uKiNFk178WT8560yUdDE82WO0CV85fZH3QuxnigRxzDnmHZ56hSd6G0XDxGI9B2BGq7
         +ZAE4Z+MQEDlP0K3jYJiTUyYrofT/q0NyvyTbJb77ELpbqVDKlICrVZ5r1cZ4Trb38mD
         iWnA4QrQzzMKrT/mWJybueeqHUBOhgMyab+yvAnpfhIFE+YfJCqztScmiuJVVnoG8RFS
         iqbg==
X-Forwarded-Encrypted: i=1; AL+hErHjGFK1JS5H4Yyxn6jEzPG2metHgK0Oyo6Qddr1EIiHLyBMxaIrpVLcTHEEL+Eo7Mrwgy0eHeerYLWuVzdzDhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEut7p+l3xGcIrdQgnctZDKGIYLT26RavSb6wqMtnvQDtG44jx7
	5KhDOcbqHQ6lL0RhT6mFpyaNVl+FLvcfjbZlhqo9ArBZZe29VPeics3BkGegH/feqD8SwZiefpP
	aOxpZAgi+ne+Low3uCpfKSzRZGOh+dLn4Q1DXykea
X-Gm-Gg: AZFdTZc6tIRrtXdpMjuzXG9HQTXu+t8w+mufyQbRoP3yGbC0l9cKyzUI5AvttgnV5+T
	vZ4dl0LrcviJ5vQBpmviNaiVBbUr3yEas+m3ImQjx7kUkTagUe5W7JhKvCyhNsIruPFrXUsgjbP
	gptcnY1RGcikIjZtctH320pVLDicZgPiMaM5ynkUSWkDqJ2SmSdNtgYtotfHWq3tvZJW3QkaZIc
	b8q1vXc4uK2/CFrE3CItv00oa3JfjHKofrm55QwGTPVv4i+MgEcoK9KGU3j+tU6zUgXqGSYDhTI
	nZfabp9p+K3gKyXUezC8ZyKe6lxSfvCjbIZUqDe0/2LMAn0nvGIpBRyZSITTm0w7Ny1RsCnWfRs
	lJ1PuBS/55UOBiXf6NfQ4tvgkv9LRA0Ynv8tqjitn0rNlHPAlQnsA6ymuXw==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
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
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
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

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
