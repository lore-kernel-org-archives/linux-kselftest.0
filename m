Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797873817;
	b=txCOxC76Qb+n4SaZpZ3kNhUiDy9NWjt6FLirKRbRhYEWfRvqv9V8BtExITEZai6oaywL
	 Wo43Pf3cSXUUoESBpbXL1uDSXNRT/6Cen2ar9G4psXU/UmCH7X5M1Uyf6H4nibAG8CW5d
	 CJeeqJ7tyHqjcGsUGmb/1AatN86XlqfBMpTMOsvoaAVmcKlg4HnBEnQ1+l/5Nmib6alyi
	 UTeUGo3/hF3LETzbyYH2ubKrFY8X5DNQELDjNVnYJiCsjgF79rTUPKsr8K3IEGHzBeCQQ
	 Ph8CjCRXjGQLIJSJOlFy/wOTB9HOq3SVLiydX41ecn6p4zA4hOci+GLsn7wCeQk0QhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
	b=0SQqzdSCs93it39x6wdQN+fT7b8F7EQtEj34Gi4G2jGrLXc2OZWq2cDbZo+y+uFud0XA
	 nVOwqxsx7jh7GRspYCfkLif7lz4bvQjENc+7cFFpXy9/bcyEKJYvxWPTafiZXBQBskTsk
	 qXsrRsIJAM/EuKkga0MMQnGnw0+zbJg8WuM6RlAdsUOKlIlz5eHahNT1mNo+DrtY+MFKA
	 U3/1qAwTN8/MCGF1ZDse33qD0wzVQI4wcLO7vPBb+H8RwmPtedWLwWum31i7Iw90jVpw/
	 RcN6YAJA/hgU9kjpHWL1Zudq6L3ZK3qrJdtmZuypZaGnDI17+J2Nz0eH5XvjQ3bLivQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="SE/XU+FL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2665660BBC18
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2665660BBC18
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SE/XU+FL
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so12791fa.2
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 09:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797873815; cv=none;
        d=google.com; s=arc-20260327;
        b=mxMu3Hu4qYGIzU0P/xP/fuOZmWocS8v6S4b7lcq3WWCT+Ky+hmESUhXf7dm26MSKSL
         5z1PUZCEEYD73jwwFYcDscGL4Vfln5ItXKMFpbjCmNKaq1brOeQTyuclGT5lNRV4ylNB
         5vk2JIdsLDH903M6+1HKBOOneQkHYBAMnRl4Wj3ld+Jp0FD+Y3S6SmTEeQV0eBVKmC+X
         wfaPL56h/lFi+6Hcii3zVlnvUQ3cY8RttfGFWbTqlSqZsLZUk1IGtOXsdK/OEE4hSuWv
         4ypjEdz1YKW1k/P8zgw+cJvvvYYjhirpowDadXVASzWDvvnEg2I00jX3Y6RP9lHwVSz5
         Qmeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        fh=PPPwZOuc7/jBGMwd3uxB3yTRaVfd5uDIojFXtO1CslE=;
        b=iAk0r1HlfJ592kiUER+Vm7mvwWsHrm9swlcjPC0NVgFozxToiLNXIaYgXnVBqyN0R6
         71AviGwWflCMeWS66Jzq1JdrOgbpsqyF2zK4Y/OT7YXTQ2g+zEwrPmQM0fsU7DxNr3xW
         u/jUTmx8Xi6vkQNeuH9H8BbBb2CszUSzUQ8XeEBWTgrmnNirB8nleyxOOy/as8lzE0eg
         zAa3pV512/RhTAY2IB27C67NamclTkn7PCiEokSksOxPSzsd8UsP1ZbH0vs63Hap7SpL
         ePRj4CSypX34XXbnUYjDeSrgs6kOxJYWsivFWiC2R5lXVQv0/dpuNUjsSLI15lGCr/fK
         rbQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797873815; x=1798478615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        b=SE/XU+FL3qLhSzomfCfJ6oyUsYCGDWfvEe2aMKX6xcF/ydkXih0RvP8V5bDEdnWCj0
         xjJDItfvQhUIV7acvt37vyzZNKhJhnrj22PSfEgaVUl0HgwEXT9u3WKsXEVwawVoc3J+
         vwp1zmCu/TiAr8T3i4rwSVYvNyKIjDa16SwPCHeYHzb29iIfRZHCycET7qnhaLKVJdmY
         HjcMHFxiZ6XPjkaG1Y0/R5JUNgmeZuMkrJ0l35dCwQWasDAiW7Hbo3bT3naY4GEsFuL6
         2yx1payrGSQmw2WwLSIggyStAKyoKf5QBdl9iEB4ukY1eAsAa2ed+l5dri2wtwtBv3Uw
         EBEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873815; x=1798478615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usqVJ0J63lJ8bZUGy4fim8sVIpFrw7V5J4VmlXSpSXg=;
        b=VMRa5Lxs54FVKfDCffW/AhpJPf8p5Ba43COzkIGUb5JmCZOjtg/uF4j8CU44Fa8H+X
         HmVCkx+zjz57R63CFYXl4MOsFh4FrZ0da0C9Qjxx4VrSRUO+pfOiejivW8CNSzeGB8TW
         Bbflb3WlQhsRm3O+ntL+/jXzqlztkaGoULMrAK1+DWF7Of+QxWeVsaXe8YCv9bVqVszl
         g/T5xVgbBxKHLoUhXEdl0xPGPg97uf5F3+1et3fK3Z8NP54AMV66e1OBo49Tpyuz2tPs
         D5nsxKCKqVU+wz/dR0PzBaeZ5WCrlzmXCzCFFpEWH2LRN/QR1J/FbBZje9z+AoEHZiH/
         YC3w==
X-Forwarded-Encrypted: i=1; AL+hErGhL7skFo3EMaO89FyZHEPElIHzaDh8ngbOyekIW7DrDbGGGvA9WorC2cGuRhI8i5QE4zGdQPBSfCgsMoJ3n2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDAeS4Zf7GGwI4NvzvXPAdHExlPLf43NY9H6qXfGemj1TZc8XZ
	cjMqoLLnnx+oQ5qzZQR2mII0Gc2yIkW1vuD9+3HIylghx0ztuenPcetsi/TKD7JJ6kbpH3s90sZ
	1FPanffpQA+/JBZ+2RgwtZ+80M/zdPjxkMibdto2p
X-Gm-Gg: AZFdTZdU3bQmrZEZ5wgTcCwwfuVF2vCwrvr4Q1aiD4DK9ygZlAG2+ejYtHUTFwxlVne
	fd/bTQIlbTKD6QcshcOvajiUB+8dPEcJsQ1Gx3AWYBBUxxMEgr+zgFtZegSgjA6QdRmgPCRdOOu
	C/Qrq0lENnOafFlYuxX8LjS3YETdq6yEH2Vg8Ne+Mvi6vPDCoVFTN/22SzE31GtGfCEoJwRZI8W
	knx9rkxCdzm/J6SwSCOQcusoeZ5l3kn0PzBxut50c5ogmV5nFqeYY9WvAUbsRYzU9hEz+voEyWp
	JMkNRE+fLCkzLX/55Z5Y520V03PuY3dcaAWt7fkvM7SZsYJq6o/TAOcp1F4luYGDYKS/5cA3ONh
	0C1Xyuf4diy+1XrvZyQlFZXKSytz6FnIXydg8/gu0rlBQtidI+BHK8fA=
X-Received: by 2002:a05:651c:1511:b0:3b3:aac0:3d0f with SMTP id
 38308e7fff4ca-3be72227d44mr20585691fa.14.1797873814813; Mon, 21 Dec 2026
 09:23:34 -0800 (PST)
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
 <1797617882.e1a12170592c97ac@kernel.org> <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
 <ayiJ2TSMqSwcV6EK@hallyn.com>
In-Reply-To: <ayiJ2TSMqSwcV6EK@hallyn.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 21 Dec 2026 09:23:22 -0800
X-Gm-Features: Aa3M54omU60SIZljCKzSr9-XO1s6r0ZfXrJZnDju2ENU-4xCY4q4ieRzXWSJW5Y
Message-ID: <CALCETrVQo=kNk20-RHST3hfOpvk89=hfEh8G8EfbS17PX-VnPA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Kees Cook <kees@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	"Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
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

On Sun, Dec 20, 2026 at 6:07=E2=80=AFPM Serge E. Hallyn <serge@hallyn.com> =
wrote:
>
> On Sat, Dec 19, 2026 at 10:46:05AM -0800, Andy Lutomirski wrote:
> > On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wr=
ote:
> > >
> > > I think you're right about the hooks. NNP needs them because an LSM p=
olicy
> > > may rely on it, but nobody can rely on a new flag that's documented t=
o
> > > go away with the next user namespace.
> > >
> > > I'd want two things from it:
> > >
> > > - A name and a prctl() of its own, so that nobody takes it for NNP by
> > >   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
> > >   would keep reporting only NNP.
> > > - It doesn't count where we ask for NNP today, as in seccomp, Landloc=
k,
> > >   and io_uring.
> >
> > I think this latter one may almost completely defeat the purpose.
> >
> > I thought about all this yesterday and overnight, and here's a sort of
> > philosophical answer in the form of a counterfactual scenario:
> >
> > Suppose we we back in time (or had enormous staffing or, um, enormous
> > LLM resources) and we designed a spiritually Linux-like system from
> > scratch.  And we wanted to get the security model right, remembering
> > all the lessons from the last few decades.  I bet we would settle on
> > something where exec (or spawn) just starts a process and does nothing
> > that that a process couldn't do itself.  The evolution of a task's
>
> I haven't read this thread in enough detail, but felt I should point out
> that this idea flies in the face of "type enforcement" in systems like
> selinux, a well thought out and studied system where the new execution
> domain very much is dependant on what is being executed.  Exec is in
> fact the main place where auto transitions happen.
>
> Can you be a bit more precise about what you do propose as the
> credential or privilege switching mechanism?  It sounds like you are
> suggesting that new privilege only comes in a VM or a container?  So
> once init launches something, it can never change privilege again?

No, that's not what I'm trying to say.

In my idealized model, processes/tasks would have a tree (just like in
most OSes including Linux).  But there would be two rules that Linux
does not have:

1. The ordinary spawn API never grants privilege: if task A directly
spawns task B, then task B cannot do anything that task A could not
have done.

2. The ordinary spawn API grants complete control over the child: if
task A directly spawns task B, then task A may fully control task B.

and there would be a couple features that Linux makes somewhat
awkward.  First, there would be real capability passing.  Second, the
process tree would be less entangled with terminals and such -- it
should be completely non-awkward for task C to ask task I to spawn D
where D lives in C's terminal.  And third, I'm fine with having tasks
have types, labels, etc, and even a way to attest to their labels (but
labels need to have an appropriately transitive definition here: a
task should not be able to arbitrarily label its children).

In this model, no_new_privs is basically implicit.

But I think that TE works even better than it does in Linux.  It just
feels a little different.  Let's suppose that we want to use TE to
make some rules: let's make it so that /home/user/.ssh can only be
accessed by ssh, sshd and ssh-agent.  We can make up labels for sshd,
ssh and ssh-agent.  sshd gets its label from systemd.  But ssh is
tricky.

In Linux, if I'm in bash and I do:

$ ssh host

then, with SELinux running, a transition rule gets evaluated
implicitly as part of the execve() call and, if no_new_privs is not
set, then ssh gets labeled ssh_t:user. [0]

In my hypothetical system, that doesn't work at all.  If bash is
labeled user:user/bash, then at best ssh can get labeled
user:user/bash/ssh, and user:user/bash/ssh can only do things that
user:user/bash can do, which had better not include accessing
/home/user/.ssh.

So instead bash doesn't directly spawn ssh.  Bash observes that the
user wants to run ssh and calls out to the user's service manager,
which is part of the user's TCB.  So bash says:

"Hey user:user/tcb, I'm user:user/bash.  Please run ssh host in my
terminal.  Here's the capability to launch into my terminal."

the service manager runs its AAA code and decides that this is okay.
It spawns ssh into the terminal with label user:user/tcb/ssh.  And the
MAC policy grants the appopriate access.

sshd, in contrast, can probably get its label directly as
systemd/service:sshd or something.

Notably, bash is free to set seccomp and io_uring task restrictions,
but those restrictions are not inherited by ssh, because ssh is not
actually bash's direct child.


Now we run a Linux container.  Per #2 above, it's completely fine for
a task (whatever unprivileged program decided to run the container) to
start the container tasks under completely different rules, so long as
the container itself can't do anything that the parent can't do.  If
that means that no_new_privs=3D0 inside the container, that's fine --
nothing in the container will ever gain a privilege that the parent
didn't have unless the container convinces an outside service to grant
a privilege.  (And the container can't even *talk to* outside services
without permission from the manager.)



[0] I'm pretending that ssh_t:user is the label for this particular
user's ssh client.  I imagine that selinux can do this, possibly with
extreme awkwardness.  I try to never write selinux policies.

>
> There's a strong push right now to use large centralized network
> services to hand out credentials and resources (like user namespace
> ranges) and ban setuid (or filecap) executables entirely.  I've also
> previously submitted p9auth patches, but centralized services have
> their downsides (for instance challenge in providing separation that
> TE provides) and completely lose their advantage when they become
> large, complicated, consolidated, and frequently updated.  So I'm
> curious what you're envisioning.

Did the above answer the question?

(FWIW, I really really dislike selinux, primarily because it does not
work the way


In any case, I'm not actually advocating that Linux fully implement my
dream, although I think it would be nice.  But I am trying to argue
that no_new_privs=3D1 is a bit like my dream, and this sort of
interpretation of no_new_privs=3D1 is fully compatible with running a
container that has no_new_privs=3D0 inside.  And Linux could spell that
CLONE_CLEAR_NNP | CLONE_NEWUSER.

--Andy
