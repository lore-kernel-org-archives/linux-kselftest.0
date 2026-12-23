Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987510;
	b=buP5qv5LdApjqSJ57k8qSbZOXYvlUVFZTT7qce88FmW5daPwgKgjzigx9ADTbLCZStwC
	 mnO7T+s0740RIHfA9yVxTtpyh3RniQFdQCVTwEcsssRLm1DeVb2CmKwBlXbDf33ii+LIe
	 9442Cifq6bPDUfHqyhfJ4+WPP30Sc+1xR1I+9GMhel6covS7PbMM0eLvYlt/4sHshQVBJ
	 REQA3oKe5TNuZgn1jOrQ9FLJMsZwv2qqlsrS2YUBFugfJ/iyxpaof0JClEn3Mi9bUE+gt
	 4jfFr4CjqipzaptcT+HUahWyTWw7TWI5m+la5RTR8IQLbY32aLNtikMTLt/i8ScSmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=bgn+ejXuohPLRMtysYDrN6U+t7kp8LPsiPerQYPaZlw=;
	b=3Yvbqs83jLwARDQxp4qEyeqfqHqsRyjEOwwRBD64XCvEyEOkb5kY6iwxy0+yslicmGqq
	 u2UMtNkRm8Klhl1g2hQoqWTDWfw4r8frlYB2AWDL0xC5/gCRjQxXz7reCLCpFxArRlNDt
	 fd8NYDyufTTwh7tC4l/JkUrQUnOXZjZWoMTl8KwbeLUnu9TUzymYR5fRjz6LbOlfGmq/L
	 DQEjmOS7TkZZV0aLsrmvtAtepynS3Hs5Gws7yWQKWRkkJWHCUscSalYQw6SkUBsA2AINh
	 AZNFbomL2QY439ZJBNLa2a9jFyWjz+/ulnQklvNvmHjDe6A8umU1lGvu7PFjR02206w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4PCK6AL;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1881606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1881606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4PCK6AL
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a35c189ec1so609102241.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987509; x=1798592309; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bgn+ejXuohPLRMtysYDrN6U+t7kp8LPsiPerQYPaZlw=;
        b=h4PCK6ALfWJscqisiTdz274lpZN4uj0b1L3BznnXMgU1PesTgAQ85V0JaF478lKRPT
         n/Mozk4trXr0kLm0aRsC+fiJ30lWiE5uPcecvjKV/3Xqq/UCBfac0kfyDa23z6DBpyYs
         L5XQyRgVYO6zi68Jrxs0U3lpXy178vKYxNNTGHZbHGEBw9igAG3IpWIU3A+SaOZGCmB9
         HsG6vOHMkwlB6fwrwj4QcjGa6lOZxBuOkfvqAITM1mT06mGestbBN5jRqXVLP1iNULM5
         de9QkAE0g8xuvEtF0tyTQZw8T1u73ohr+COB1bY3urBCcTG5gtOvTZ6YYqCU1y7odyYK
         CyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987509; x=1798592309;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgn+ejXuohPLRMtysYDrN6U+t7kp8LPsiPerQYPaZlw=;
        b=IAdD+QxXZrw3Jakyf1Z/CtoJA8wDJ+7TH9N9WmUWxH+QwwqjR+Gsd/f+LzYs/nsQPr
         1wO5hr7aWkdiOI10kmTvI6oszCviC7acr8lba3EtOvzJUzxTlqjErFGUMWL1dUmRynGd
         opYVUaxmITD/zBEa5Ciih/bonYZOqw+IQBNprUP7kKxeGG81pfeYSzROcQiZfuJaxHUS
         DgBhWolLcmVSfN6SP2JpwIK4jENBQ06L8WQjEkMStPNZrd55nhve6RCvzrOKxz6N0bQx
         9Ic9yCHWAdaSE4LbwWiNSC15V6SyXIFVM8McZWxi4ca70/gLK1ADDtstA0S40SxiYj1z
         Unjw==
X-Forwarded-Encrypted: i=1; AL+hErG4Cq/PZTNakzImtXzRFpi6mKyNJxp/Nh4AYgtWPerOwe8xfgnHi4es/HP8f5zGSuLuMt31xIujTx8CtGsIPsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ln2Ujk2f9bstiYkjylU1p4YI0MLk3bFX3AHOFDcXWgNsyRF3
	yDsQLuIx/OXrnj6EGN0+ZlOQssVaq4vb7U6celbPTLGkrI1F+gJpukTS
X-Gm-Gg: AZFdTZeOU14TatQPiSULjIQJ867MH3Q0ucM6Gv9bgfu9MZdZ/9z01gNu2VA1DfIBk+a
	wZccW05zn9k4NVTLdLQziEGs1KsHzWM1CLtgNmvYqBlxxgPnL1wbYkKRuspJHKA0XgCywUzAKzN
	xnldh9r5NbhyRWrVvBOnBhJnNNAsA+vVTbleVlbyCMVXATIyZR7bo09/EokRVVjWaZX7yKzwSWj
	FJCgVS4iqRD8UrbsQtDkjZ19Oo+zqwquoWxkTeWBpQZIsETNY5JZL2YGZpRu2SQ42Abtnyvxfvo
	jtCtcfjpL0/DxBiShVU/gze+I1oobhjX61oq6DUt5pNCbU1pDCFVTlFwMPAcdUS6bUrTKjvbcUV
	6ahLkZkvNOeuRriuSC8q36IhmICvJAroMECE3mB0Ja9Pa/HUXKrGf+erKSyx5A1u5xXc5ronGWB
	0ISk5DuHCchCxMdZUJt0Lb8ZaW85E0PONx8Ae+KiXBglqwld04cRdIofTdx0gI9REpjKel8K3hN
	IvrCBObapHESj9LW5byCQXdGEm4ugp/XabEZX28/A5AH0IYEl4eyequYRBNoSe5dEX5+eBm4k9/
	oExdCIFZaWRJa1lFP/MudBPCHySrnvBk9lGKioYRaFrEEbJx7V3dRVUHRHHsmbxzf2MVKx63RHA
	hcRkCeF2EjlaaBH41qYr6uwzPvPaJ5AwGSgB8kt0tED91fCEwvf0buphEpQkruJ3gh5whyR45dQ
	==
X-Received: by 2002:a05:6102:1624:b0:7dd:abac:a0cb with SMTP id ada2fe7eead31-7ddc0036223mr1698483137.8.1797987508639;
        Tue, 22 Dec 2026 16:58:28 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a363279e59sm2754543241.12.2026.12.22.16.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:58:27 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:58:24 -0800
Message-Id: <DNRPDKLZUVEU.OPJVUYXC1SK@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack
 write at a variable offset
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261222230743.19188-1-priya13swarn@gmail.com>
 <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
 <CALwH25SEqOdiACEbnUQ0vtf_G3CLQuienhPow00VK6DHY+L5hg@mail.gmail.com>
In-Reply-To: <CALwH25SEqOdiACEbnUQ0vtf_G3CLQuienhPow00VK6DHY+L5hg@mail.gmail.com>

On Tue Dec 22, 2026 at 4:52 PM PST, Swarn Priya wrote:
> Thanks Alexie, Agreed. Real programs don't need it and the mask is an eas=
y
> fix. I will drop this patch.

Pls don't top post.
Teach your bot manners.
