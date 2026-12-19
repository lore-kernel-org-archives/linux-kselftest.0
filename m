Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797705979;
	b=yY3XiKxNvID3DVwwCquac/1tQRUrkNm/dkFHYN3rEQ8m8y/YP/24xC4Hwfs8ii0sZtQN
	 onb7uwl71rKcXRSd8Tgv2NeqkRciDX92UPdlUvBfVK3vVdUtJeMQMKl9nlBVI2b5Pi49l
	 iPP44Pb+rh932ahPEd7wjSAvBZMDxFDgO9RAJVKYN8I4EV0rADr+UfiqLoZ6k5F+DAUM1
	 K9PHSPc0PHz6Vz+BV/99ezyjmgawZVG19zMor3X8Jx7x4/HkVuVKzrezfD3hxCdtwDXhU
	 GpEGR91mbtve7wbZXXsvfVY3xYCNVDy8RsL+22DIRj5u2qUiUQMNtoUFSsvHySZHqZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
	b=A2OXCQDkT44vQyZIyUeBI4CtK3uZhlTuPBmhNoyO/0/xE9VdLSVRNpIXc2XiaINP6K2A
	 tZoipQksY1V8qewPGjrCXWE29rSSl6tgs9UQ+ENliCffx6mw6O/2d0Aj55cR3wmEjjXD/
	 Gu1US0CCCyzvWb/0NHKM2+Jcm0iAhlPcvg4moCNDDvOF2/P1e7Ydack162bUtCu1AZmlD
	 V4P+ueh5PYzk/F+zL1NmzXNmhUXEywWBaBtU5/Z6VDCJDCXb9yi5XqA9NkkEc5LMQQaqe
	 cGSqWIrfmgJQYYWKc/9OZ5fLKt9LMTbORyxbcnq7BsX88bwohMmTo8AvPqgIC6GTbRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Cix/k1zg";
	arc=fail smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7308606A336
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7308606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cix/k1zg
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso2938586e87.2
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 10:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797705977; cv=none;
        d=google.com; s=arc-20260327;
        b=hsAwHMXf253ultyS1SKG3fAf5OHLQn7GrMlu8SXVri15I921JhevLjD/GSPBZbI86U
         PUczgf2/Jt7FvRK66x2gxZUdwTpmPr6XKLdcmxzMHIPWO4M9MKGAe51G7ADLZm1586Qk
         ZnOXQY5aYqCppPXdtPk7H8mwQIPLCInlctBBGAJXXpRQCGRQlwO/s0F7LRskAe2YMKAh
         t1vvPgc0IXz8OehX63x8kqqUyvykkS3wguUFxW0YnW4UTVLV606dPPncgmkurN2dST2l
         TeXFH+E10PbkS7OMGBkRZzKBEaD42RlQzDH4YDoJ3GtBEi0vKqRprXKQIeTVRfKQCKjO
         s/Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        fh=HAVy4T71X7GI5h94AQg8y79/Dl2h7hm4r0PO/t8CcKU=;
        b=ge4EnVgWq4GVYzAcjEcAV7oB4p543AhIIhLj7GqR+wd608xNFpPn7df+Db1dNO7bPR
         gvge/ud2vzcUw2ec8Ocr71f+i2CX3se01g5nubawj0hLzBSxRE81edbqBdEpd4GkzC/c
         lN7U+wxGYgWKy5r4QHkf7vg9zYxWi9N4PhJmu8kKzsXt+KBtL5kepTl2de8NVtfDtZtm
         BEiHKOrLlazC0pHeLUFMS05JjlzS2nD+vBtfXq1jtcUNl3Jvi7IyKKucyirEcTbvp+m3
         QdbU/ndysrJzFYvYYZTpR0dAnMuhdxVfiMacJv9ZtjiLtR5kBsz6Bz3T/mGWxElqvb2Z
         9GtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797705977; x=1798310777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=Cix/k1zgZspKgYJ3FdkKh8RiXm0PyaOXou0EGXvFkD6qwjPjcE6vS56EHMp0izWrk5
         vLgyPdqP0xuUXBKgE+a4XcvDPZ1Tov+Qi2C1jfffi74u3KxlQ7nsgHEI9oKNTMz8NZGZ
         6wJSrBGu0Cx2qDBq4KuW5Kqs3yePrtUq3s+rqgYhe0VG8kCxPXaNwGLx1ZEX4J+RdhU9
         oQgQPm3M6PvMBGwj0Eifu1YbAASypR9fpn8JMkwuApUyLys9Dt6/HlQZIVSjatzxT6pw
         nEShI4jZtwi+9PPmOcEc2UWY6FJ7TNMNsB2m+/fipWCxiHUmeoPgoPUKl1Cb9YBAYKJR
         lmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705977; x=1798310777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=ZQ53+KRurQbk3sMe8G2uBQu20oV+vhw3+C4eBbGFm1GiyTuqiszNBUmN9eU8ImalVg
         iJ2Yvi4HQM21eTXGzxj0Le35uirwbPSrN3qUeKx79DLMrMQSjF0Zz+SMak/WjpXVnGQf
         DpntJey7wxwy8wi9NNSagHkh/po2va/9qkCg3migYeFRxNV1iNqGOtEGUMhNlD0WV2H+
         ikNzfuhHDf2rTSk9qYM1b1hkBt+7scZpvF6yderKLHTDj6esTT/jeS62pPFNLV0A8QE4
         pc27azV+9NCFdUC7bpdmTJ9RIe63DU89PTK11bZLPHbEX1X4y+zPZBsYA6lKXOZQVBQL
         TJmw==
X-Forwarded-Encrypted: i=1; AL+hErFg1FT7S5LhhI4Qewpwrz6uVVlWhDoyA/zKUM5zznfE9GN0Y13EQ3W5WU+QPcx2Du0mBqhOnSfDYZSVYj1dEUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCkLyKXknjEDJRg4jE77GV74iYgQge9phY1ZTHGs+Gzn0pMBrz
	AJlt4VfGIW8Vn6QGZ2RybobvcLt9Len0EEU/sFk7gNk8CDRGbyf4W2xR4cVFDXr8wtSYiS9RK0l
	hlaqHU0WtxJmkd9dmmqHVs0PMLfd/Il0Q2EV9TkOr
X-Gm-Gg: AZFdTZdkXNHH0wFornQ8UwaRUBhVWk+FcL+2pz+7gLeO74oF6iiUKZj3kjeF5R+wRnR
	+V2Q2e+JBkComu57pikoUu5U+thbY1SkEBF7E6S3NDoPhlCnwkaDKxbDmvAkMgqGjtpmmNF+glt
	qlDBfSF81DG9ulHUAjG4hX3ZzxKWXv1odiQtPy6U1emquOgnxTyZQtDQ5INn5NEebmP+9IqLHmS
	YCJDVdNrUwp6wo5Q5E3mVhV2XCLP3g78sNLuxDh9GaQXNCIszNx5WMUpXg38c6wjH6N4FOsT7G4
	K5HHLSmP6PdBXsS+uEyhANyP6ByEN3czD/CMaM+36rHziifWHAGR5TTjZJtBFBF4qd5vaPrhWjP
	0BRuH76aoeZa1GFU7SYxhwOstX407ptwj2zO7Iaec0d9O9emNcJXlIpE=
X-Received: by 2002:a05:6512:3a87:b0:5c5:5c16:db84 with SMTP id
 2adb3069b0e04-5c580a0cb2cmr470525e87.10.1797705976594; Sat, 19 Dec 2026
 10:46:16 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
In-Reply-To: <1797617882.e1a12170592c97ac@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Sat, 19 Dec 2026 10:46:05 -0800
X-Gm-Features: Aa3M54oiUfucSXUsPVqN6_WFiFppeSDe_F8zDqjCV5sePv-v2tSkSyHVu-V7w3c
Message-ID: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> I think you're right about the hooks. NNP needs them because an LSM polic=
y
> may rely on it, but nobody can rely on a new flag that's documented to
> go away with the next user namespace.
>
> I'd want two things from it:
>
> - A name and a prctl() of its own, so that nobody takes it for NNP by
>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>   would keep reporting only NNP.
> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>   and io_uring.

I think this latter one may almost completely defeat the purpose.

I thought about all this yesterday and overnight, and here's a sort of
philosophical answer in the form of a counterfactual scenario:

Suppose we we back in time (or had enormous staffing or, um, enormous
LLM resources) and we designed a spiritually Linux-like system from
scratch.  And we wanted to get the security model right, remembering
all the lessons from the last few decades.  I bet we would settle on
something where exec (or spawn) just starts a process and does nothing
that that a process couldn't do itself.  The evolution of a task's
permissions would be strictly downwards except to the extent that
another service actually hands it a capability.

IOW the result would look like L4 or Fuscia or even Windows :)

And any task would be able to ptrace its children or seccomp them or
run them with full syscall interception freely with no interaction
with the system's security policy at all.  (Okay, if we went back in
time, the debugging API would not even slightly resemble ptrace.)

And the system would have /dev/kvm or something like it, and it could
run a whole little bubble that runs actual Linux, because we brought
all of Linux and Github etc through our time machine, and doing this
is useful.  And, inside the bubble, no_new_privs starts out as zero
(because that's how Linux works), and ptrace has all of its warts,
etc.

And it would be really useful to run non-VM containers, even
containers that work *exactly* like today's Linux, because, again,
there are terabytes of useful software that want this.  And the outer
system is enlightened and even formally proven correctly implemented,
so completely unprivileged outer tasks can run a little bubble inside.
(Unless their parent turned this off via seccomp or whatever.)

And here we have a choice to make.  In the outer system, we would have
a fully strict rule that there is no such thing as privilege elevation
on exec.  (It wouldn't be controllable -- this hypothetical outer
system would simply not *have* file caps or setuid bits or even LSM
labels that are consulted on exec for any purpose than asking for
permission to read/exec the file in the first place.)  But: to the
extent that the outer kernel views the inner tasks as tasks at all,
and to the extent that the outer kernel implements exec for the inner
tasks, what does the kernel do when an inner task calls exec on a
setuid root program?

I think the correct answer is that the outer kernel should honor that
setuid root within the scope of the little bubble it's in.  And that's
what my patches try to do.  Modulo the obnoxious LSM interaction,
since we don't actually live in greenfield paradise.

--Andy
