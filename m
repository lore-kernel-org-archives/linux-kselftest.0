Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632673;
	b=N7dRlR8tqLmvKFlychshJwbN0xUOCWTWvjg5HrfswQWB0vpzcXDNFrDkNO4K2I6nZG9T
	 3WsPCU9hbVqZ88zIqDzuEnvlWiYoDTUmafdZ2pvaq5MOib0iyk/mE0qCy5ivrBVCzNl/p
	 66WB874u+HtBkbp59ePKwihLaCvIeXu2P7VLgkI7K0jF7X2YKjQrJM/+A1TIBCyDGLcPF
	 Hvg1hjisYXtPtcEF2UWjYGL814PU+jiMRm+vUcpg2AtnMYh/3v5QfbbTd1eWiKBcY1ofj
	 ekiYIFq2uTIx5gZjWvgx3hPuTiqQK86JQwc+HPXEYaxDzvlJ1Z/dfavXYmxa24mqC+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
	b=IxNsjZUlHSN3ZGP5LpsOPMc2dRFdCi5i3a0YbhEmvfrPAtjG49wpYHxEvLIm9BjjM6S/
	 sxRWJTz5Y7n1l34RBc+QhlGOJmvtMp2YPF4NwxBtmDsIZhpHNQrfwcYIoS7PDG8P6mguh
	 JCcEkTyC3UorIN93tzxk2TCPUHrfg6EQk8kAcv11oYhrzzOKEPsgvo0uu/7i1YAgaLrcX
	 d5j80SLcxLne96N8aLCduNooein5uYzwM85R5maBc1iCt9Wv7LP0j/XQGZ2QuUefiCCB2
	 qPhSnaze04Xhm0csvFkjTdOGmo2gjPm8grvTpWThhNHNBNrZDG1OT11lFUibpKrw9gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC082606A332
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC082606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71dfb31eea0so302297eaf.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:24:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632671; cv=none;
        d=google.com; s=arc-20260327;
        b=Rd/FYM7yOX6b+PDzrWCzq9s4aO6QSCuKhUVD7MYHlb3AkD4pIvMCMGdAuaKfJ1d3gC
         vJpYnud/yXq7ZWEYmhyqjFxSSoXBnX4R+M8jFRXg5CeddbtARvVnwLjirZ9RrgOrZuuk
         i2mXmUqFV3jatv8pbEFMXIlgDFsKAPs6ogo9nQH32ONFBglpMzPNhnCXKN632mAvhXb3
         JtX0wd9LPBOFRqa1PfPBCx21alm6thcDoO90k9tYtGkKGSRFjMqxyT7tYFilvSQbS+bE
         4uX4BDmgYXkAtrwrFyMp4rkL3+4KyX68ozvFbdemZirBfEP3iPu4onnA0QeaVwU19noY
         qgWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        fh=4RBDDdD2BuPEGE1/q6WSNraitZJZz3OO0fugDfHci8U=;
        b=G5gi6BQreNMH5wqbymcxFmEAryz5doSPWXp1RhUKSEAYpd+sj7qBHZGlV0D5N74SXx
         TbPmQQycmrDN/uN+PB1gwFT3+2tUiZc2UTvHWvKFKVU8Xw2rt3exthyvxC5ChE7tJ8N3
         iXmD5l2wgWNmlnNR30Vt+b/Yyltt+3VFfC29jXMQXyiGuMEm4+1iLAa9Z5/8tdl5BOIk
         fV3EfeXMXEhbhfCHPs69mRlKAcg0OPCRZ3zi2eKF0F18Ilw59T3aelfmE+xUKbWXglCE
         VqnRNpf6vqx53JEERYNz9pae2H5brnnT4xXsq46YaZ/uysGcNEEqRHO+P99PrEKbGWez
         46Xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632671; x=1798237471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=ggAkeaa1l6Ae64UzBaMGcm3ap2BzdSz9IO0Fb4g2cAMg8pTcJ1U3fUENO+QKYP/wuR
         S7B6Jh1vugPTmyD7anUDCoQXc/VyrPsgL6APuX7MWDng1JRh00xEzz9uOlu0XAwyKC5a
         /w+9idzQpomPYNOpDGO0yIY3Wg72NrMCYUAWMFlVG50hxolYIn1gA9u916OJz0fYT9TG
         MJUAvGJ+8trtK2Io549WPnh0wbQTDUqXAB5n2ZJMFn2FyCsofYv9tCI1k9d6F7VMPyOn
         OU9MtqEqRec2m18RjHF/t9n8Z5ljKJF0Vo/0GDuQkc07oMzkILUsy9PElaFV2zNl4jMv
         VkXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632671; x=1798237471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=INCQMPMD7LU2qq5cz3C04m/ohi1RHa5iU8ICes9Hbg/sy2/PqqoqvA68tQaMsAetxk
         VXyGj7EOD3dI6g3OgyE6vck5KEaVqXJqLIM7cLnI6Zm/h62OZOICbLMB4a6fL27cpuTI
         NAyGUjOATuBnLycHQL78BLf5OMUZd6zvOf8Q871TKACfW38O7k93GgPio+u4wS51TgWB
         QcHVZWB9KazgKgEp1Dy4QQgFnaggaQTbET3WZqefg9Tnfnb6tiuxWowH+Rfq8lZDXQXX
         oFYzYqnyhrdsefltD/Yt9wkHcUFqVJfxe055u21UAlSp4LRGWrCNeCbt4FAr7E7r3QQG
         tRIA==
X-Forwarded-Encrypted: i=1; AL+hErE02p+u0CnjhzQi3Bsr/1RU5wd80OetFOt2riHZuDosVK1jfUmqW7GfRDjNz8Sh0XDpSX7RdAb5z/6kKOSqLGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/u0/ikvaoHzCsIf9AMse6HWrAjxbtWSFvO+LJeUVQAiSrE62Z
	eQGlx5L0zbTRhLBzgirTkBnZDCVAQfZQS3t7O40kztO7Mb8NidY3V4NkxAv0rvOYYoKIniUjltD
	XsWFfBBDx+bl7/UZeWTNHIMn/H7SiJ4g=
X-Gm-Gg: AZFdTZcfw92ggNVaQq2sleuzajiiumY814AHY16iHkYD32W3vX7o4IVSQEvyhj5jUPI
	0hk6f7ZWJglyAJF0Vym8oJByJyhrFVrK912ZZsRlY3YGhFYFYDEMBvQIRdS9HYgb+z26YxBwK9w
	L9GrAccAX42IW+lJ5c/cehVIuL46/50zKorUIlQ+It6PwojNT6qMbuFT603Kax2zXKeR3Po1QbR
	Vj9HeBBDx3FZM1imtfBTJkCL0bpcHzDnrP0ifEYBKs4dR/bLefhiXNpsvbDvEoP5Gr9D/LdZGCz
	PVHLVaFMr2vgV8HhuqauvBbfbvu3O5RVGfhadf+/2xh/u6E2KUKfnVP9M6WHaNG+piNIZ3ooWZ8
	941aS7AzBm006WxU4I10LCvDS7QZtee8Tc3C2sa5luDX+08s5ajMzU+HEGkNSqMO0WXcrEv8O2g
	==
X-Received: by 2002:a05:6808:1a0d:b0:580:be1f:2812 with SMTP id
 5614622812f47-5853b40bd2amr234929b6e.0.1797632670847; Fri, 18 Dec 2026
 14:24:30 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:24:18 -0300
X-Gm-Features: Aa3M54qVUkiIefgfVfoi90Dd1kXct0ulVmDJyYB4UqXsbVjyy74o9ZQQDo4PdMA
Message-ID: <CAGSyskWXpoKzAR_cSixf2yeGY+mrEgB_JV-qb+c9JqKJ7wvSag@mail.gmail.com>
Subject: Re: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Say that each target has a console of its own, called netcons_<index>,
> and list console_name in the target parameter table as the way to find
> the console of a target.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
