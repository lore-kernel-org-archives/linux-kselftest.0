Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062899;
	b=JTGRhj5f+5G05b7djS04GuKcMx7LsFmNrvz2bVz72CSmCULhfL0/yPsRj4rHgLbcrGAh
	 QKRhGu4LT/eioYN7Ze3ubi6KxVddfBQdywGAZeatRqZxOIfYjPK4qaWBg07OLBzpleA1o
	 0L0k+ts4xZ+QVfrUOWvXMERaTbCh5AMUMopaY5ub/7j9F1KJzBdYudFfl++3inC1+xzwr
	 VeSRASc0/tgpXFY6+L4igsKiSxvr0aZRBuaduhyq3KMLzv1ofjbKWCeM84lAFASAPxnL/
	 WaUwm5eQpPVK8QFqugCuCIz9DRWawuU9YrG42uComC1B108TUtTXxmbR3Kp1Q9CmF4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
	b=xBFDlFXhJeNxoi9ooVP78HFo//TX7HKNqz7ZMDOkE4C7lNAAfqNA43TT866+R8ooilWw
	 bcjgTzcO5MYcLpjZsxyoTX8bpkQrZfnvTnEaaOu4T1bzBNheO1VfKK8q+aAoA4bmdlBA5
	 fmUCaBCUbHMGa5YAjYomP9PsOTxlwN5qQfd9LC9SnL+3hwPwX2SmLVTKCYiB27J3EqRYC
	 ZTSI2AwNROqU/kYsxSNMf4Kb8PuiW4CF54IQ1lREQlt1Zu8NJRcVFiY8WveqhvjimkKia
	 eRLrFVVQ/mugGXPU7ULyjM1cDC695IgSxKWl+Ztk5ZZ40A/ItT7SPhJ4VQ276EVshFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKMz5G2M;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0BF606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 18:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKMz5G2M
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1607695a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 10:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062898; x=1796667698; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
        b=LKMz5G2MY257C65PKGohktQrO2fLRef6XYF3ijk8LDkvq0L8w15jL5XK2+F7B5NfH2
         lvWYcp8d2IITHRt06fyxb30eji0rO1jiplxccYHUTxBVOV/tevS8DM6W/vT2QpIogQuh
         fO/4wPoJG1nkK2/08pU91euY9sEDfijly+VLfBfO3RFsl/tHN5xkuCpFKVViOM3/10Ki
         asuTWnbZmf5pmolyTR6deE8a3pQSpEpjqAwilD/XD+VxUViMkHKbJEUs1iUkoJl6/x60
         uln7xCPKOjvenVmo5uPhC3eT0yZpC/TheVq9OAwVVHd9KXceEXkyeYRhRfmVqi7QuY5v
         RGxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062898; x=1796667698;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
        b=fnbpfpNdIHpGxrjNpShmKoffHWjnsN5eLkRbIbjXITDQ/CbQvjbT76YLUZARemzrUo
         jPZPHWUK85eoqr2/AOwy3AweP+cdIRyB9v8dOa1h38C7z05sqfL8y0AzPmwKQNIp4iwC
         Bxli2JCkSQDtYaCtoAq8STxuQHyt8KtoSZQtNNw8FWGOOU8cLHaopzzdHOjfZF1D/xAP
         X63Xqd1jeYK/T0RJ6H/VPvy6EjhblV8Gnj4eqzikdLyt0NOqfdjGUooYgqbXWPWEQQfI
         mAz8oyelTAhkQda+lMMq8gCQi87YwH4KnHQ0C6kJ/MmX/5PqkNvadMb0x/j+MkRmBfrD
         Euvg==
X-Forwarded-Encrypted: i=1; AL+hErGliVDuOliL/ZTDLq3UeNeZA57Mgu+UB7+oPkTaGlkZdwKMW1fhkpyPXVkTUAbsUId9nHUUYUu08Sx1WNIdiDM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QZd2UamPOj+vc8y9bi3OvUty0RWnjykkHoVS5gZMORmARNKgh
	fG259aor4XjQv1Anqw60WkzXKxfnwe1obDtynOORfbCtYPs+qr/UUc8q
X-Gm-Gg: AZFdTZfnyTfbB8FOyyEWCJ0IDgpRDFTyGAoHbT/YtdVJGrR+Il2aUrnOtvJ3I07U/J9
	RL6YdeLvkcGXkDoDZjkdKGIAdYhlohRA7viRu1woGc+R9SriEaRuF153Educ4JIYyKbz5QDCrJI
	FyNtBxk+q9Zk7ZcsuPMFt8uMNJXRITwjgBeKWKxnPISzntFl4wTecg2n/VkhNjdi60HexMy3Kq0
	aqrI1+Yqzq+lJ8sGRBC3x8En0FeY7olfdQ6vvefwyrjK3krQ2pGLxx8dFGjeTDabJTVI4SY32v5
	yW8CdJr/lLRaT7ZfD3L1mHbnnkTRjI9L+WwCQd/RHeGSdaTTtKrOwRtg5lMDwmGFI/ryMXVGuU3
	Dcobly5MnVK16sEi2GiSuYUCsWRw6kCBzmaW71DphGtRqNGWuYM37MTztLAd2AtrmHT0YaWb+Rj
	+jjTdjdqdU1+NZcN+UxGvuRlUx7o/4nlX4KAfHntPegvzIRMtUUQRQIr7RGq3vwwigbJIXCif+N
	ExtJ+gtm993XgTRkRBligC42/iO+GhP9V7A0moFPGx7JULfmQC7W+vt7KloHw279HgBv0dwxfSw
	F39dGW0MpN2KSrXRCy5UikghskzF++VS/ibVtDe1rRHBSDZ3vjmipqjM2YQr2nUDQ/JPn0z1eSy
	cRl2Ztoyi2IX8fZT4dcjTNo0+02/W/ihslQ==
X-Received: by 2002:a17:90b:3cc7:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b41c93cdc8mr24055429a91.32.1796062897780;
        Mon, 30 Nov 2026 10:21:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm54405238a91.2.2026.11.30.10.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:21:37 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 18:21:36 +0000
Message-Id: <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
To: "Mahe Tardy" <mahe.tardy@gmail.com>, "Sid Nayyar" <sidnayyar@google.com>
Cc: "Anton Protopopov" <aspsk2@gmail.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Shuah Khan" <shuah@kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 "Giuliano Procida" <gprocida@google.com>, "Neill Kapron"
 <nkapron@google.com>, =?utf-8?q?Thi=C3=A9baud_Weksteen?=
 <tweek@google.com>, "Maxime Ripard" <mripard@kernel.org>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light
 skeletons
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.20.1-355-gf870624f6c37
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev>
 <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
 <aw29CkSnTXrly6az@gmail.com>
In-Reply-To: <aw29CkSnTXrly6az@gmail.com>

On Mon Nov 30, 2026 at 6:14 PM UTC, Mahe Tardy wrote:
>
> Hey Sid, I'm working with Anton and we are interested into merging this
> to have this for 7.5 eventually. We've been following this and since
> it's been something like 20 days, would that help if we re-send this
> patch set with Alexei's proposal. Thanks!

Pls send it asap, since I was about to do it myself as well.

