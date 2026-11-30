Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=IJnzt79/kUM/G6KFeNbAMY8aLr8vjIqLg6BIJW3JALphHt5XUb+4T5llK5BxzkocIIT7
	 5TRaVrRzztiyutoSlsftXLTQz2+3biSSu1hRZ1QEkhtF24GueWHNtnXlmR7GWlaKXEdU9
	 7o++r/LTQiPkpOkp6aDCgUTyiJ86aCLMhbcT8S8vRHPQQd4XM4vDYXJfKw392qcZR5A/Z
	 qgeaHK2lZgeeNx9SMGfxpRblcYKEgTSTgkKjIU/nZLwBS+Z0wDnKWYUxlJ8w8yvPoLyrL
	 PBZA/5whP5i+3UiRCIUNmo9+KSLNsi2y8BdiQFCquUyf+NFin0STLbsNzm6UJq79CLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=kpQLO/hditbpixz4Wei/+tqYCcwUTHxuSaJW6MNxAfvpVcqPrS+kEWZfqVebk/bdJaCr
	 w5dhYAXHZfOhJ/i1Z134hLHKi/H9RzoXtlmICeW2XIV6HmD+GUtWkIMkjgROGAimndym6
	 ngSLl6jwh6xiNcgixDn6++QxwT+AtashZNUnQcOuZ3vV8UaoghKvIkGp4YeQpOmeiCUdd
	 WmCHjNysTt/92HSRz9X+fFjhWn9Ogl8XAJgNKdrjmpx+Vfz5rp15L8vliryEfeYTsuH8m
	 7riAWz8BwSaKFaO2heR7X7PwgcFIm4LawHmItgjy+iAsJmakQL/epBUKELiPHc18x9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E53D606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E53D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db3a48dc6so13156845d50.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=PV8RfOXfps3KPUN0A8gnt7wtyHnlb5/uSylNbCAaboAkoki+9XD7bSZunzLSIufOg8
         v/FtirR9XVA230RgkdrLinUfw6y8dlXYHFKKuiwYWYyA250WbR58u8O2GR4ZvK4O75b8
         TWV88nZsES3kfSHKF+GzXVtxfC0V4XsjyJIFaAcC8/xKXcHFU05dfTdhTPP0x/oDas5R
         RUsS2eKLFL6o26vFgS7xl9NwINN7jaSf789r2t9RwyELGOiR8vkAEegM9ZjDplRDJ3b9
         HoS+lgy+5BnGn0dAK0ad26p31FfiwqstELIp+05299IGb6CkNTabFu3trkWCovQiZOJH
         z47w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=ISuJl0kdCGJY6Plo9TMMqNE3gF/rIGUef+5dlJYew58=;
        b=ptrojT7UwVc5ekuEnBJ4E5gJEqE+VBzRC/7kU/l6Crm2U+Xvzachnib5tPNvWljQdq
         3NP1wkdAKT3oJ4E1wm4WlHJMAkd28aZz2qwK8CJbEDIR2UxfaCnUb8N0O2QxjxiJimES
         FE3lKWWd5FU9nHZWvFG1xg9VMRed7PLqd15uAId6Xup9Hn73nVLM0mUMEJqSAzeGN1K1
         OJM9hdI1nebfUq95B2gsQZMuP5bO8T84NZft+LfipBRULKo9/VUR+oT2kpqsEot8clyp
         63pH5UI26Tjaf+hp/QlHOeNxdOc18SEnccNrKsFC0EiTXDBlJn0STBWyPKaU91Kpq9Rg
         WdtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=CFf0GLggPHn7Z+HoYJNm8Yj89RCFUiE29Kg9LpfPFS9V5Lkj5J/oGMrA5oPpJtkRSC
         pVcWethguq+98gnnecPPs+OfUWYCPGgBDXES2wIRogBJKp2qbh8HnSv3yoBgmsKnWwb2
         mvUi9/HgCJANFwHMo9Nr9xAj3CuFEBvNmcsfUEz1PakgL8tN+QN0WOPU+1oE0A5APcOK
         yJYi+ALV83ON4uei9soY8DK8bXyDI/j/NuJslKnvLzn60t13qzT7zP+x+AoKkbi8AmGM
         Y854krGM5rHHSJrCp+SoTWgxQ99QVFQMZubnO+ppkUuhrrnhwGbghiP+qkS2KpW9YhNf
         M9ww==
X-Forwarded-Encrypted: i=1; AL+hErEDxZMF5GRiGawRBqAEL23xLQ8BZ6D9ZNEv4U44kdpXF7OKphamY2BA1YUsBw+COZTy2V0mboPEx6M8uwPqUMI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B0z19obg/kLm0bNwfJ8u93ENxn6xrZ6PzK+AvBqTRWpnY3gCA
	bjTZRjZu0fT8l3iEfkAsY32JU0O6gOMucdoxMlHzQ/asJRQyjRNQlV+o50I1np2pd+JbYJUhPlC
	ceCyhSWjoAekHT9ju8REozhFQb6m//8ghIHEGH4PQ
X-Gm-Gg: AZFdTZfVJxfFF8NjnNXP1MBkt8IBr7tA6T6Q9REIcKUUv12yZViRrp4P3+53+5JBhxH
	y8FmmzWu3JGNwdfOBkl1UBVI8Yw8TpyrdK/bjdNkUq5Vf7y3oN3Bu53F+z0SZWPQoZStC5O4tWZ
	MAOWuTmpCQHkdnDzVxSNw3jHGm0zLGj4gt+zPW1Q8uMNAeFlxCPD+izYPvUmXQ6k6f7Ajpia2Qy
	QmK8R6cec12Z9Y5B3Mf0tyEONP9fxfR+kLRASUF3EdWQD8cXN0+Qx7DgLQlDFWqSOUsYOcRyhvU
	W/UduODYuJqQDhmOjMZJF0ISJzxR+AHgp7KEpk3eUNClubaS3C1y0tLIaF2RlA69GXIo6Wqzcgo
	j3EWHn9N9/nBkX3zMvGjCjzQk2dNIf4R6t33v
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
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

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
