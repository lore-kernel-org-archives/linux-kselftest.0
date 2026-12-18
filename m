Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610596;
	b=3Os/fSSD9utA0e57dvbWsFc69aW79dEOsvJHMKPVxtwZ15EoMVTWCoYz8/r2+kMoscJR
	 PTzj7fgZ141B/IYJkRsfv6/cNJIJbOyZUzY9ou1HTZsrQM0Lg+q/EPu6qXWPOnjPJDQlm
	 WMcqox5zs2QqNK/cHXWSzw3PtppSAlyPCrEc2RiPtlpkIhMtq4eHKTdC4mBkYF+qq+56y
	 saG/rmJ5HzP1NXBoakSaTjtJNH5o8G2iwV2t7S4l8L575n7TJ2/JI8u14uypJU8qw2jHr
	 j/SqGJHo5SbMdFFXtCFUWcuOScq7bIKcainuf5RN20cPG8Zm5wIx/3diOtv11I2MBFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=fubEijO3/BR/IhTXpzmJfpf2ZKd2PkBSgq1mTgoTHz10GgYEPv7SNNSudoVivei95nJJ
	 hnhnkb+qYiIlXrkVvuAphZKjI510//MczQRe68xUpDehcLXLMHOHdO+iCRHEuvMknEgkH
	 Lta6MS/3j+R6gvU3n4tFeoZ0SbJ8RE6CECE7Y0MO7ZVLFocje8i/QoX/KH5FUJXVpWW2o
	 4g0l6/ql6cvleA9dpkH84K4I6l9fRW1Roeshojf5XuSyz/MCuCJY+5YTgjURwky5fqdPZ
	 qIKpFnxBv9723lPdgK6CYA+SdrZ6Aa1lujpGyS17sF69b+X/FluP3JJvaVlT7GU89/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8DD606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8DD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so18609256d6.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=FfXSHBMiPYUVBPMwpb/Qhz8VrNhVWcFEqaQHveeS188ygSnUBDn0GZPxp+5sxAXquP
         C/czOqhSrvEfFCpyKwSQaqPfvKpLiKZ+wOjxO1ZWWHtOBrq10mcyp5kMCmI9sXvBfNdT
         10zMHajRYnK0gjVc4ptiS9y7SISKIrn1ToYmyGb1ZqzwfpHsr+egMukgJHPtICST4iG+
         v//Apuk9CjzkVCiJ9HkaBe/4cIR5ddh8h5ZMReyvbsQOmqxNoqQlDqxueR01QqnepCU/
         cQHcisLS/BRxpIaS/MCmKZS9AH7jiNyImgJHCKINA+UypDMfX7JKgYAWdgFFRJbhv1lD
         Y2vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=mVq5PPc0y/6In+xXfU7Nc0E4WkfW1yXItmrePmHmrJ0=;
        b=IyBUr4hBMTTKj00xKhJzhq8E4OGvAJE0F0mIRX/FO/skXsRb1JeLndaVQm17h5k+NP
         Jrn5n/IkvF0NSVvaoyq4ovT8xfYDpsir+xR9FpkxzEGztvAWxeGZB3Mj4TCFCNSsDfV0
         9k53D1BLKAr3OdlBEAnPQMcibZ+L7Wt9UTm7JHWWiluyFHII9tqmxRSBgCBh29N+9+E+
         jbGnxM2xYl4SZcX63UiejE3lJCyU0z/hllsbblPe6byo3YruDOvmT9g95ZjZRu93LUJ1
         80vQU2BoqNnyb1m20wxNd9dum0dDNNg6qRehRtdB3xWdAO5wo/riIjgErIl1Gscn/2bG
         Ykhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=vRQrd28NHcbyecLBRrywaEPj4m5BS/t5yPRmynfz+yr4B0owx8P9FxqeKN2g4rz1PN
         utthdjuSjUbk4U5tKKB/VEMfD948sUN/tklCp46HSefUeNpr0fxEb8Z5+7RZ88sVYq43
         +JvSwX3GGDdmb83uf6RgI8VSuCLIkZi9fvLERmH4jb84NX9nfXLS2hi4gksFLrbY0kpm
         0fY7P61iWK//hzP2Nh37P03pcpwO2GU67obYs9Y7EkmXKBRsj1UGWflQ4YK4giX3e6hc
         vyW1KFVGO7PfynvaAbj5Ghk2QQSWgYZPHOl/xiJCurDNMMMls4coC7PtAiCfg/aFeDCw
         ImFw==
X-Forwarded-Encrypted: i=1; AL+hErELWGRR0HHGjrvU/e45rn+mlocDBDHg0QTPhuQCpIQXgQKokrt6yYJgCIU66GdVFtc3Hem/dY6WGloCivGw+Zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGznNndbiOR6vs9CyjFzUCdaG2WA63sIIJ9jK0EXpFcjgrXW7y
	CDLMsUyNkwfVKyeB5W+qzd6o997LFaD8szJzWMxBgAzqiH0u9v2uisJWIjccUu8L5ymjXPYKn0r
	wZOuVFgxBLTH8a10TFR08x1b1c7VoWCRinz51NLAZ
X-Gm-Gg: AZFdTZeWllPrs4ff6TmN29NlcOGaOi5MHxAIE0CYBTdfdYa/PiQmcvLvpT9cUhr3t08
	uQBC3uZHW5HdJmXuDvxlymc72wpf+3vUImWIPgY2Kf3EOwFsFIyscZ1u0PW9UEBfmMPSr0jMK9H
	5zNW+CxPV88BTV6FGMGosbYzlF7YhgqMW3Oi3ZWXMWCi+y/WcfhD56CRWnLzn854vu/LQ+5Rd1T
	fYysVw0/PU5eNp3he5UwppXxsrTDwqxo64Nxa6yGrFjcZ6+j/a/hmvjGjebKGV0VqBfBcqSBxc4
	1pgEmTTKtb5xfwplAecsG90SWtO6c3+6jQIwTkLhDrEQoBBDLWKlQF45YbRjQJqK6hw+EEPK6l0
	eETxl6wPyHWqP6J5OY3bEIliuVQnqaHDkMTHDsf9bm/g4w5u2inhrcRzeUBeixfqxEtkETa5Fw3
	C8
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
