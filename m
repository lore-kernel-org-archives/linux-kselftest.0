Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796463490;
	b=UQwgJg947Og+5tRsEbr4rG0pnw2DuUWYCcZ+CFggRE47kIL51uH7FoZnK4CzwQ9uzY4i
	 upQxmyF72qmXDO8pyZXn+wBH5J7x74ZjpTUesxBgogrb7BEi0Oz8RmKaLNX7u1JSNQTIB
	 CKjogxz4x8s6gmSk6YvJaFAtJoDKABV81hTStPCiiGyVSzbNo4gYgmvS+1oHOwJ5XvjkC
	 xDevDkVDr4p4q77ijzvZATwAqRFz0wwl2OLDMh0Vryy3vcrhab46SAWQWpLdfA8OrlGGr
	 fZn8ylsIsuCDksIWXSndN9gy+8nuAVdzVpGpsdgf3ED3OnAnbKFVlwlIda4S7aB7J3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
	b=yW4YnA7OqHpcmReiLl++zRudfPVwyZQ4KQoRJNNJg1KIbstUAZsN3ddk8wfIivQOj9p/
	 JUswjA3ITWYRQdEdjTHM2b1PV1Dp+fcvcAvuZ6uiwZvEN0UlVwfDQC28UfFUhmMyyZXfF
	 hOQ5iA0BunlzxLJLCTTf56i3AqdqjBu1fVVdWZxex6neoWzBb5g2SSM3QU6HNAcx+NkUL
	 jLnEdGf2o0++safvub6xeYGHnCHaHC3NnwAJ5LoQTSulnd/XaXqWLQ+vFi6Ryeo/g7Zvy
	 RmNIkJSAg59mdo8xF/WrivT9GHkMTPMaGg01S0PPAd6gqsY5p3iNnJhrMpdU4KkfZFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm1czYwm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B88606A32F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 09:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm1czYwm
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo18299605ad.3
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 01:38:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796463489; cv=none;
        d=google.com; s=arc-20260327;
        b=Mww6gk3RLyoM+OZmQTiXM4yPYoFFdXQbvdEzglJL2fUaqoefKD/gJRTN7Y7a6mGmpC
         ldswrH3676GRbocCFuyryb+qjyhpQoJKBLdQfSZF40s4owmVfejebiJHCqj8ubiVJvw+
         ZmRLJ3rneWIB4zbNPHJ4E/1KcK9I7QuDW9NwXpB1O509FY+03nlEtEuPL6Gqg+PiLBiY
         wo9M9oRuLVmPB9HYUu03ZoszU9kUA1yh6L7EoSDvk1QJfrNptnQYtI4kQU2q20tOPlZc
         MabaoqCFTiriu+yW5wearC61xuzPzQ3S1AOMbJSKnhs3TEBw8sjiXZIwhA1c29ho+cht
         npEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
        fh=5qFumqxtn0czVolVv7iFF9mSDTe+YeOKj5S6nlVG7iU=;
        b=gmVikHlVVjd37tpx3T0hBEtrqNJlceOG+PXGsC/B5xoJREMidBS5Z8FogQWNVSIVUB
         4OQg9T65BepSVe6EAzTs+GJmQKehKlcWdrtRfPH+3Ll3VbBojolgRen9lUNwYR5vqOZO
         cukQb+l8fhU40t4IEuk0I7qJ9kaPingZZNlz8jGZmlvEjLC03Hgu0LaBuQKVk3OLR3a1
         pNMM3U9u+e+Y03vju1k/wumOTaVciexriCagbZDk06P5ee+AFlZUBJ7XXu85355VFJD+
         Gs8VbdGCzpu/oZSSk/YT1JuyjBASNvaWjlORzp7SYt/8Lyh6eNa2ArcvTWmpfXSxnmM8
         EZ5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796463489; x=1797068289; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
        b=Dm1czYwmX+w3PkTn8myNixxIFrLdHhGqqaDW9wqRhe91RVPdAob1gugLTwtNg5hOr2
         E8aorWDo+JjIaT+vjzmd6j5YDXccHUe48Oj4CbI6QXI4mOP7lNYDY+1RepFZr//0Zqy0
         yD+nbMdiYuE8eB2eA0x8nPq6O3l32uTBtO4QJXfX5B0P0uJuMZU5CRUk5Y7AwQENIyz2
         RmBNVe4y5EP1WF3EAZsmd8hwc9nkxUCHkdRIaZB4PEKd8bKqAq5NWnw+ReRHW6EjuvLO
         LbzicIAh3ZEVPaJPSunJYGYOZFbGFXBWgjH7SJ4FNo1V1yBSmQdI909qI4hunKhCyARh
         3fmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463489; x=1797068289;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+zpTkJnhB6JpktRgvib42QtbtTWJ16DLQzIbnHp+k1M=;
        b=lUP73b7GDAYQx66EKSEnj8YRikkIWIREnZYyRNyGAY0YIzB/W8f0tDslh0MzAE1gBG
         uWT+2yVfQKtuF6qWskAiVl1s6CfwF/299EEgRv0HZLIMrzaL0m9MXN72/epnGJj1j+kZ
         IjMYS7VZwrqA2Ju10M5KD6mpc2WWeGgo4vwN249+aJkhbl3oklyWy8EMn62D+35a+eJa
         MMrY9IKbJRF49zcpPMmHeeOnJuSQBn9ClfEu/cdVfEbxf2WMwP2qGagtUjx53CFdBL/G
         yA8fqabVVz8UlvJ5jBe7pky8/nBQuGD3v12YMVRcOjxMb2B1AOvf1+BpZmaIhDBQd0YT
         TFJw==
X-Forwarded-Encrypted: i=1; AL+hErGYBYExkw0d22lxSAUhv2++KPLmP2H+XVJ8p6drKQxavMPhZsYn7NDlyG6NcAddI4KUGY0u5FOKYoMIceX5ua4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf1Kn8FtdII5bh++QQTIgeMDgt3xi1Zm39t1n/nBR7Xm+NMbTl
	j1taPvZvYas+qrXnmjpxqo6N8v9yxn/18y+aLWCFusZUJQIZqBWtjjWkjCvaybrexDLCgt15gqd
	RGCv8t4YEQkL5t895XN7AYOaAXR1/QC8=
X-Gm-Gg: AZFdTZcGCguS3GcVTZoB+BtQTmg1QokgAicBGZHcA18YklThK6N2Qi8HQKWDq1dz4nj
	TobNxV+aJbeTpHSLhkJIKfSH57xFDmgJ28CSZk4UKiF9vzDfdQlS0eL7dZhLpg9PqaXYPBtJ5L9
	2U7oiqhPiI8EqtMolZtljqVQP9Cai2EnI2Wi7m/L3+op7EZhlInBc8DSP0TygCTaSfq3+c5KbsE
	Jgi0YkCvgr0h+VAZsmViMujVcXWicYKGoyv7+aQJve1j7Zip8MFudiP2t1iApi/gUUnO7yGScF7
	XO9OGbbNoFSOH7rFT54Yhx/zZ5dnDZEDafUn0Fbd1ZgOY3vQs/iGAqkd/ejMoole3CSB9EjlyBB
	tAnGUyU58QZhCoAGOFUZgab79isf0OYOm5qIJxgq6t8GGPGN8v+IAa15x
X-Received: by 2002:a17:903:1a0e:b0:2f0:a586:81d9 with SMTP id
 d9443c01a7336-2f1ba223d7dmr46004335ad.50.1796463489276; Sat, 05 Dec 2026
 01:38:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204065906.1256-1-denghaowen59@gmail.com> <20261204065906.1256-2-denghaowen59@gmail.com>
 <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com>
In-Reply-To: <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com>
From: emerard <denghaowen59@gmail.com>
Date: Sat, 5 Dec 2026 17:37:55 +0800
X-Gm-Features: Aa3M54rXU1A6J-K_85DAIgLZw-pMmXih3XKn3X00Ig9RMpDHmlzRKe0i7nTBW7s
Message-ID: <CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP+Q@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	deso@posteo.net
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026, Andrii Nakryiko wrote:
> should we just special-case "char" or "* char" explicitly?

I checked v2 with both BTF signedness values for plain char. It
matches signed char when plain char is encoded as signed, and
unsigned char when plain char is encoded as unsigned. So the match
can change with the compiler's plain-char setting.

I'd move integer matching before the common name check. For the
exception, I'd special-case plain char only: if either BTF name is
"char", require both names to be "char" and the sizes to match,
regardless of signedness. Other integers would still match by size
and signedness. That keeps the bool/u8 and long/long long cases.

Does that match what you and Alexei had in mind? I can add tests
for the mixed char cases in v3.

Thanks,
Haowen
