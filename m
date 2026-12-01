Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796163479;
	b=V6i1OQywJzvJYfvR7v0ZbiVDV4Tz6uECXvANTRnVe7KLOiwpG6bqQXtcyquUBFpX31io
	 FdgVuCy2Z3qqj0iap2OP1DemouypgApxEGKGDFoYxV1zONe9pzO8AmlTsuXDQkvcdY0ru
	 qxjw5Bwngveijb6ZZbdUtZ2MCbqT+wjY8iDfbyMyGJ3PjOcufvEssf+vymKcQjBsJ9mTF
	 P9S+WbaOzMaUuCHlGPq9Gxa1O6oIK1NIQFR51EN3mhdQd4WrIAVAN+6+nHE7R3m2sz0tr
	 fjYboTkjRaD0NeyimkWpheTk0+sooQGf4sS87Qi6HKK9CgQDJd+hSb5VjVA3yVxgxCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=h83FzsWuNzEbVRSqXeHh0JNtyFxIgV8PHn3p8DkVnCR2EW/pnVNThWnmxsJ5jBLgzJnr
	 ELkAAcxpYx6NHkBgebzbvHMYq3CTVW/2zGIBE5D8JM/EUz78W3j7upLzw2MUpLHv0laox
	 SR4HBF8NOKNtRrC51ktrZ703L9Trj8M7xdS7deC++wBPjOWUunXfTRHxsrRLNCa0qb9sX
	 3RzeQ6SGqKdtN0He5HvqH3Bj0v2SGKniD8qF9ij/XnPAPXI7W640EFnry7nl2v853KV1I
	 u7RYiUVzbiDAatvlbhPo6772EON2EHFHXkCM2WRg+WS7jbyq/c5EqY9a8Dm7fj+QyeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=fail smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9637F606A325
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9637F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso123259461fa.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=kf0oR9Z1E/t+k7vuOzFOAu4yNjV3OcvkBVo/pL9VcFXFTUdfLybHloO9fCKSGntLQ3
         ryenPK2l2rWnvmEjAk70QTxLM64i9x8tCSAfMt6ZwlO7Q1MzzF3gV5ZBVZABZlA/Em/5
         MCu9CoakKsnZM06QXF06rMl2WsHA6jOgqB7wXy3+r1Pon6Objz+flDhkSZOX0Vye37Ek
         RU+GijvRyjt/OC9eJFAKZUrYDglIG69wRlz+RKgWfg/KM4STvU+d3X54cUmx1sn5mBpm
         mH09dIcOW3QLuQmf9Chn5lwaPDQUupRTETnOrxnMA8qE9m1Nc30MhUmsgEJrOy0lqxmK
         RmJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=nmvt/OEcvrWcezRD3/MZ+qbSoP1vYdQm/Xjv6h+mo8k=;
        b=NO+j9meu4hBsNu5sFMMCdFSPqtfOHgNALvsosQLTEPqDgpTkz0Y6Mk5ofQxmDbkypF
         qmOIMMHZ4ILjA3lm5/2alOWSymeKR6GE3PT2qYsN8ozm5GuCynKE3YsO0qMm65X6fZh9
         ufU/MlxeCgS4n1tVo+/zFzineGPwwUwexQJQLXmA8SygVtuNxHchqxuw9A2KxuKryCBt
         vKWOvMmerHrmRKaoGTpPRcf1+Qv5/Z/m08/5OU4qTlnw+vLwS9RjXVwucSmAh6j81hL5
         HopiXU8eK77fIaidUo0DN1c+iMX+4SE/5SNfsvCgaLMDsD3BgO7HNaf3SsvgPE7Wbew1
         dk2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=rbwno+0bdq15//FBX4NRQ+HtUJBGFLMXaoqUZslCv8N4i8/o/bx7z7b1CSH7Cy8wME
         KgzH3O/7DY6gCvBzksNIi1d4COcH0NM7elSKoi/X0oBf1JWIstWUZ/gAZM+nUcARjebt
         8WIq2SRqiAnUgEyLtvC6SAAwmmwJPhD8lSCxzz23NRST7Iv6lZzl0rF7KQSX4nnmqtkk
         qCJppIt0+fbYDX9HFfXAW/wYZgeCmbmmaotZjGrS7Fwq4QIxsAeu5dy2/TfY5e/21leu
         gtD5VANyujDU0nR0k6jle3FiW26Fw5XpcX05wHyj7eSwE/JyPVKW5WR8Foqu0GvBXmHU
         Kwyw==
X-Forwarded-Encrypted: i=1; AL+hErFxQD34cSN1VEQoN/+nlIKsQZcpXalhljKUOHpQyLGqY7tYSqqV60r7qGJph6N0qz/AbyN2RLg5XuB9yysmtys=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PPGDEXoF7BUWZaksIjf3BU0KSpcg8l2jqVPWQEn8zfY8cSi31
	tExtlW2SwpF58lIQXiMmQ6DPu/aWPMdryXRHXRfTC8nu0rxlCCMdT+G1ed3ROzszaYVCas0DFWO
	daLkz4HvwXmn/JyOj08GzXV0DxxBPNw9grdSIFpzJ
X-Gm-Gg: AZFdTZdiGVLDEgxZo1UpRrBG+eMfWevcSplHUo/g83xR8UbsojwGzOpqTLNt2rxsPHs
	woC/EkPBTmydxghvW7CHHx5ncI0RdMbH5zcCweNrC8T34hSy/a+rsb+v2SIjhkirnJFrp5qtjSj
	H1qkbDYQZPkJNhtbIUPBzv7jsU3oYvpfsXEPZiKDvLCDBA/h5aVZb0DA471XNfS/mi7lk84d4lO
	nAPh703bcZ9T/NJSz+umoiMXsOahQio/VySvEnJvcqkjfWYyZKHh27aOLVsK37qf0UnafDceGZ4
	J8AxEcodlM1e769MXsn1Q71TQBIWcFSAla/hh+GXk98ssmDZqj9ROW/qqgUQy/YVojh7pRTRR0B
	9KmeliwTYc6UlFJd6jfQuPJLnSX6yJ+o3Cg==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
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

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
