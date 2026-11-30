Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065201;
	b=T9Gvcpr7e0tvMl/syshmtPS2ssuBfyJJsHUe+fOeTqoLC6ds5gsfgepAOsfh4u7d6MQH
	 Qk25ggJc2w9/kvgjdmMFdB2WjPYgMtAZ0i20guSg4k0bdyJF3vOvE9XFfR6ThDE1P8vq7
	 cjLk7mFjT/l15PLEoQEQ6ho9mXD8Ps1A0vNrRRXIVZu4KDShdMt8ebrTAsUtsjDs+UZmb
	 pciGv4+RtIdVjGz+Tu4+681QUmFzO2TlsyW/L78gDghluIiHSR64+lOptBpqVzHn1GeVp
	 d36l1oghWdftWyavuvHOxCWyw8fefjLcs8RwA72CtcCKN782NFRChUG3tXCnqR3/glg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
	b=At+Tb0zrieiro5bpiFSIrR+cBK7zFzOCjgmGpyBrxaibpUFFgLPB1ep3H/7tAiI1b75Q
	 QSGlHJKpmroHgtEE0qoC0b7u0yN/Ot1q2xr6v181SjbW3z2RRd2QLbrFG7QkHPcR4mkck
	 VXNUaDXNiMOEhikMFUR8ABoQQ0mRASvSRr+Kf4DwAIhri4CjJLPQcvvh/c/YmR0ufsc+M
	 HTcj9a2PqknVnFkFI4cO6QjmgMZNM+vB0CxvOUf0hr09dCcJf5fl0h1VT980sevt+eG4I
	 yoqc1vN+erPkJLosHwHRT2jnhpwSl7IkisAnpole9xFtQZEdzQkcaP0yT0YTRpJ69OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765C3606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 19:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765C3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Bje+soTQ
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso6302660e87.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 11:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065200; cv=none;
        d=google.com; s=arc-20260327;
        b=IUHqY2qUWjaIPR6+zp9RTaH84RCTSr7cuCS95YnshrAQMHGT1gb2hrDK+iNEIfySzM
         OZ1ZePdDJhe82k5/tkmtE6/dgN7iJ8TACyyGWPGQZw/IvlmfiVwCdT82ONXngNsL3/wh
         HR3Eoe94XndBX3IPh4lshiz8vdUER8pumY+2+RBxnJZsmmMT7R2mXZesPX4uZIEsai6B
         /InddcCEtLkFPHlA8Cdga54v655WJv2PqrgikKjIHPnVz7jtjQNgREWFpbbp2OB5CKJE
         XlDg4W7VGnYmRdT7S1LmhweU/zsQRyTEp61HutXsTYpsPcRSPbS5QX5BOrWUAsMxbYcj
         S0FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        fh=X/NDozTlWqGtXHnw1Uk9+/evqTEEtIr8sI2SEE5W730=;
        b=Kuiu1AkT22qqP6DSOEoHQ+ixZjzPmnzfDDKXbVx5gHfOn6BYbmAGK7V0jiqih4V0J1
         79EqXaxgOf2103n3PhQTK8sZ9TTO6Yz/Zo0TNnZit22q8pGwpGUDahmADvVN37Ab+HoD
         sLiUKi8EsOi8W6geDBvJdICZEBHow5oYSe11PalDc+NFzhQf/7yK8Thx0///6j9toETE
         sHqb1GbtUGtjVhtC7MSlctrjEL3abawg6J/faQXUj3pcR9rc23cWFsfDqHS2qV9bcS9F
         HXK0lahsF5i06IeS2g8ZsxisqxYwPDvtOIYqh2kzhNMuDm+iatvwfSHoImh5XVbiBqhp
         hiKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796065200; x=1796670000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=Bje+soTQMePnj9u2UBgEDCOMV8On8oeM/tsP4OqG8CL6Iue1K/eM9AkbXspN+lQJZ3
         QW9nAxsO57Pk/Pndj985fkyg6u9YusEvfAfIIYe6YmJE7YAfBONQF4RMfvob98E4sGEt
         thRGmIRQhVqNpQFpUk76Rh+nqiYB/0jNlTyZGPcmSW/bg7isMsRqBmNhnl4S8v5LFeDG
         7eiCf1irzm1L7P103YrZdiWQeFzShoX9sFnfhrL4J0JMu0SzjcUAKuVsUZAoYNVlUKin
         QX3eHwsBn3kA9N1KD2Mx2qfbAobl1dsefmiMUhyqrIxm8J0YTZmg78AGE6BnhEA03Grq
         N/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065200; x=1796670000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=eDeRn+jEopMiyczo5HgR/NGK2yQO8tjrqf9aW0asELjlNA/RiB70d2ySlRHfHnUGXj
         aa8DkUVv2Qr1Y18u8XBzh/3gK7iPJMIV3gCZZxiK/MiOusZi+wah5TJC9BsdyAcwDXgO
         UyTEzSy3ycJ+9RleT+Hh3AN7AirvYWKKMOaAoqzB/sIpT6aSQNJu9J9pDbLs6s+A3seh
         ZLZKev+LJt2Y/++DeIuVDewNzIZoi9uP7nwew7wciYfVJi41H8tvvuCvVCInU4c3GnHx
         6ALFU+dxevWM7eznLiPSv7ELk6bMKt/xgvR5pWJL/vpX/XduSlQDikpxMXNhnSDfZH8+
         a26g==
X-Forwarded-Encrypted: i=1; AL+hErFa98YImFkPGLIFZLGyZhU1GGULE0YtU+b2FU6TZWdJk2Uv1raYTqtc9t8hvuMSOscZsYnx/2aSLItPq91dB28=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mK/bku5mXwGrKRND48AX5qtJwfw4Egn1/mJmLiai7aU0PS7lZ
	sImPXOEXK1/sm0ybOg8ziLnokxEvWAThDn8k6yCefkrRH7Ob6qB4KJcXi+ieUIKaOW0roS7qVzV
	r2IuRAGlOWI3caUQMk/30svpEz78KIoAKwbEwWZvJMf4MSth/LMmB2g==
X-Gm-Gg: AZFdTZfughdWXjyndyB3tyk/5Oov4WZoit55R4H7ZM9yzvyh+e+iR7K5Rdt9m7wKnAd
	XF3lM+0Ev+1LL6JRMngx2L+QJZmz9LO5bds2xQmw14IFHUWowHIGBsbV+kGODLPqERMwYVhH6lw
	Llhxqyo+ZgOc911Zz8LWiL2VHd4dzen9Zx29dW1XFQqTUfbLZgZhjxiEqse7Bj1YIak1QFjAHgE
	m+Th9HDNPNHtuKjc/m4kbedTo4Lmp2H8CiJq32ZJLcvHgDA0kNILz/JO+SMh0Y42m1+bfhC/Qdp
	FRHSDJZNrkw/ErIuXCzuc1D3AOeWrFY9AtlwtvRhHcUhN/nwiGSrh/R6G8NDWQkbAZ6G1/9YXgA
	QUWcxpzKW8Grij62fDXnA2PtKmATDh/u7W/cE
X-Received: by 2002:a05:6512:3f0c:b0:5bf:b22d:bf30 with SMTP id
 2adb3069b0e04-5c1bc8466b1mr12059552e87.11.1796065199611; Mon, 30 Nov 2026
 10:59:59 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
In-Reply-To: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 10:59:47 -0800
X-Gm-Features: Aa3M54r7TqyfX9Nbj1U-RY5BLpaEuHTu_WeFEQqMym5W_iCa_Jm4TZTy_nuPGHs
Message-ID: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[replying twice because this is two different logical threads]

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> > Define a whole new set of privilege bits.  As a
> > poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> > privileges - it's a crappy name but at least it's pronounceable).
> > EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> > CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> > EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> > tmpfs or overlayfs.
> > available, and that my epriv proposal captures much of this but the
> > cap_userns proposal may be too coarse-grained.
>
> I'm rather skeptical about this. It means yet another set of completely
> new bits that will have to be checked all over the tree. Some poor idiot
> (aka me) then has to keep "may use netlink at all" or "may clone a mount
> tree" meaning the same thing while the code behind it gets completely
> rewritten. So especially for the VFS part I'm very very skeptical. I
> would absolutely consider splitting various mount operations off from
> CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
> idea of what they would need to be initially. But new "attack bits"
> don't really do it for me.
>
> I don't think that plumbing a bunch of separate bits on top is going a
> good direction. I remain confused why we would go down that route
> instead of just breaking CAP_* bits into finer pieces and massaging the
> codepaths accordingly.
>

So I think there are two ways that my epriv thing is different from
cap_userns.  On reflection, I think they're actually sort of
orthogonal:

1. My proposal is completely decoupled from userns (aside from the
fact that I suggested a bit that affects userns creation).
Specifically, my bits don't have the complexity of being tied to a
userns and don't have namespace-related evolution rules.  Instead they
are simply a task-based upper bound to the privileges that may be
exercised over *any* namespace.

I like #1 - I think it makes the API simpler and it makes it easier to
reason about them.  The cap_userns proposal could be switched to work
like this, too -- there would be a cap_maximum or something, and
ns_capable would return false *regardless of namespace relationships*
if the requested permission is outside cap_maximum.  (I'm not wedded
to that name.)

2. I'm making finer grained capabilities than we currently have, and
they differ in a couple ways.  First, most of them split existing
capabilities into smaller pieces.  Second, I think it's valid in my
scheme to take an operation that currently does not require a bit,
make it start requiring a bit, and default that bit to on.  I think it
would be confusing if we added a new capability that was default-on
(included in cap_ambient, etc).  Third, I'm actually doing this with
EPRIV_TUNTAP and EPRIV_UNSHARE_USERNS.

If you have a way to deal with #2 that is tidier or more maintainable
than my proposal, I'd love to hear it -- I'm not actually thrilled by
the idea of adding a whole new kind of permission bit.  But I haven't
thought of a better solution yet.

I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
new bit using the existing capability system is straightforward.  I
suppose we could say that CAP_SYS_ADMIN also grants it, but then we
have sort of the same issue as with NNP: there is lots of existing
code, including things that will live in containers, that wants
CAP_SYS_ADMIN and won't know how to handle having only a subset of
that subset does not involve having the literal CAP_SYS_ADMIN bit set.
(Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
confused.  I even have a script that does that for reasons that I
consider to be utterly ludicrous.)
