Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617466;
	b=dJOEKBUYOJQmYMdCofG7rLaAnklo4r7xbeGD3hN0yE7uXu10ZiATztR0poAw8lgKHPEK
	 UIJacThWwIZJ8E1vZJ43cQnD+50Q+gpKYSykadVVUcuHsG/CqiJPW0zG48o/NlwBNETju
	 5mWpidTp14AVEcq/CwV7n+one0XbgD7kbFmUaDekeB/OMAVIzIgFVKPLuTmz21KdEKfQH
	 gLvQCzWC9Bwxf5u9X1INc9DVzqCq+QNVqNjE0u8+MrqSXiQPpjEJNI+YyRDDqGtH3fCnR
	 HvXNmfED330nCw9lRjzJMyIzjbQmGB4CqjKdySZOQb9tPjMuSPywYsCruC0xggbdZgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=If56b/t931AcTuMhi+5X7MRQQ0fislAug0f/gh1BAzHJqfkaqyK9/1Z42dKF3ae66uEX
	 OhB1YDfdCq74dUPPkyG9LYR4UEvXnBfkj0vAnqQYOLQgMyZTKT3nHB15GbkcUfQqSLTZ4
	 g7gy8SSDYdskmhduKFMREN0OYFskgSRxJtSd55W/4xy+z2qsoIZ73cy7Kysd5vxyoC/YT
	 THUiKZ8+yVH19bsbTnLmLqDCzcdCyTiXTVvSmp0UsNn3ZRtySqHfCwF8wPMrgeQ7rKF05
	 cRbK0aJym5N6Yc928olRJOwZ4bhgcilWzAUXnbe6nDxJkURaJyfDAarLocqAk5r87nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C26D606A331
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C26D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1627323e87.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=CkOuOc3JqTa6sD+u6aGgtSrEXayeXUz+xSPMD4vcyowus73nnoAb0VRwAV3sZ0DRYC
         0PBJvqAush+tnwV4L81C9k8s9Al/Heq/vcAfm/4ws4GBoXnjQf4AVUQtaXs7N5sp4wcC
         Gv2Zaum5YDkgHuPvXY+0oX7Se11wdGvE6ZJsAuXtWhNX9AjdK9OxTkiAy+kFFBXX5gRn
         UAntDY+TCh+ZSVEsf6/H/cpUue2kfiEnJbZJkV/U/IzFcVaxSWP69xpd26QsueBMDsmd
         n6QIOCZnAVGKc6O8EX5xJ1951R0ep5ApBqdY6oXkc3ZL8zLpAhC7kWuRWmFhHmUTq01o
         SWcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=Lv93e3gep1GiFef0+iFVRfIzEFZ/s91omgoAmuOff2Y=;
        b=bO6+SLPCpQhun819HuGBJ1jYYYHsWFPsBS6Fn60QWLG9ICn9t/4ZuvtglV/mcpKgqb
         xRM+E/icHqiL1gGFA55omUdQqzFRypr/FjWIKUS+BEceHMLZgwgnjLhyYxWApkM9J1Sl
         7sqT96XGHFVPbymufr3av8TbSBEDNwfI31+XH4S1w12xL7EpQspF5XTRCVlSwbAy1gEh
         nlhZhV8O/aGI+JshIh3JdtD8p+WILPk1Mf3xxlmX604AJNGse1fwexR3xnEPcA6zB0EX
         /7zW13uSUQhrjCWg4X38Kv9dRintEArsuE9nUIIk52oBMH8ytV1iHVw0bGzgHF19Ntt9
         OaBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=a54mOCL40CMb7juMpuxsH0jbf+p7rnuE0D/bqJIfo/WfCHmAoH9SHyqopPaTtJVfrJ
         /MoVS+R25O4ZKX0tRF01Q84Xd5Lr486mQB260MOjsybZ/k2SBAyAc2DoOzyFxLSaVdTw
         QWYFpSMF/K9tAJOIp+GvYoI5P2TZmmrqAmRsCnUPyg7BGwFyVQOH3+tjMBvNoeed0eg8
         +kyj1vrt7wZuaPw6yRTH6kR9lM9C+j+Jqdk9Hsdpactloi8ZxtNRsLUl4QphgoSUzgJK
         BmYXnRT+LxYPuXr2/WmI+ShYvlXqjaqoOmdOgJIlg3Rug8QoVe3vDucyNaOZves5R2oB
         UnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=1mLrq3YQYrFiku4vpuO4rICmqdaaYxK7xiETo76383DmdoJEW/L34hTLxVB+5XGljS
         +X7hEg4e3TQwYfVCFb671kEbS1HxXfmyCGnJtwHr9l/4GuJaVWj2AYt534sN/Xq7LM4I
         +75Z2r25gH6z3QqwSBjKnXacl1c0UesePVO7RlQ8W6I8RTv+TTesT5lJST/DvPge+kPz
         O/8ERN7yl9lCEbYV7uNYfaYvJsIyZ0YqRMyEfCsnuc/jvR50gtM4VrQJGwOHXb612L39
         JekXqc9BuTYXCyvrP0lP2A4EgEkA4hsSMOG/jjaIbsIxo4GT9Ls6tZuMrZgyl1xmPUlf
         nRCw==
X-Forwarded-Encrypted: i=1; AL+hErHjaEm2sXfjIkugCu5O1gpPm2MWiJt1CsSgqfPgUWTJMbXpFfcBe3aPxvzdytzF+LxEj2BoYRaW/G9rvPzm0X8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCLgLmF7nFs1ChXxXsDnMeIWu4q4L7hguByq7TjoEHK3jLelhY
	svRWWiJng5VWBRKqMdAGM8O0fHW2m+WGdPuzO3iFjoMTGDRBFyD8LmoVO3AF1H4oc816ONI61Cx
	+23otGyFAb8vf8gByM/JGyl60WWbzFvS5JsU8GSLY
X-Gm-Gg: AZFdTZfDVdcOpzsvOJfgfECsWAe7oM5X1UvrKRAyHDrEn8vLvDtrfNmoLTwHvbPi4Cx
	kp/QC8pD4KJbuLuzCvLbwvWk41I1F6PVXy/OhNgYwIhpqeONacLq0B9EjANwHsN+w7HXpUvaKT7
	JZs+A3VWUbJgCPP/GJMsG0JhFN54Ykt7IOH1FfQB4hx61mFGuCWhSBau104Sau2MGrbr5DQnnaY
	PdONlFtYGCYOktdQYA4Lt0LIxddqF0Vxjq/WFnNe7tKbrGF4l84e4CmEOlQYFd8p321U+LUcdCr
	g2UEGG9iV7z1y+3Al+7iunoFv6nM7sTEcaUkvaVvaAkhihxh3Ppm2cV07EQVB4gdcFtfGGGEQv/
	ONuH4oyr9HGe5cXVycvpM39wZmHVsx3/ry8ml4qWW2TE9M3vZS+zDyqTp
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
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
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
