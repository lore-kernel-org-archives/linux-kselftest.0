Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160949;
	b=CfCYB124eKBgip1+Vay3jnoA+oI49ahjwdxT1pDtoYorrUUcWa/6jOdbkCNjlqw3ZwB2
	 IIo1AVh5qjy9L4qd+DYN9iZG5XjdddIGNbk0e4Im/FzZ1tOFl1+m+FzNd44LjQUj/9K9q
	 QwT2uoFBr+8Ws4+WZNqgoJ3gAjI+mXP0FoItZ06vPrANVxhqiJzxrW7h5FrmsMfTdp7Ok
	 citetnEM6FE/Hji4Zh+0ugYGqQi01MqeGcwftU6R+8JoU/brMYpB+Zapqsjz59x1JVh/Z
	 1uDNOQ6k0vLWEhwdh1JppAwJCtfseW/IGEW4RQEw6raFwntiLUdYN9xF2mNdulyurSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
	b=AhKrZEm1hKkkKCOSWN1jawmossvaYQNvRqNSeFcknM8tuM2aqyqDs2CZQ+80A6oeA8Qa
	 UzSnKVyIqwUmq08PKBM++5WToj/JaWhMeVyZb4EQ07hTTmmizltIquAXfQMhS5t8yJ5Ds
	 xKJt5HsDbOhzTXSxqtZqd0ZNBnLQ7kWEt0qDw4KdBRAyM+aN9QXRt2Scxua9q5Y6hUeNS
	 6ct+lQemFdQRum28Iz/Xgjn22xLRPWOjUkY4/gEorBKvdnEjHDgZWo89xn7k5X/FNtZ1P
	 hoH0edqChq+wHY1z/mx2iCCLfIo7vZuUZKeghSpWQ/zQjKcGF5aKRGsdQrbAIIiXeqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/Wubo/y";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D4F606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 11:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D4F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/Wubo/y
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so5771424c88.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 03:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160948; x=1797765748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=J/Wubo/yG2+h5WOcu0RURbCH+T9dnfcI5clBkhid4zowFRlJfiLXmDsHSKT6NM0DUJ
         Ewx+oO8Ru/LWKyKVDvidutEQI39Wn+ONYHPv3U3zWR2dD0tw0otzyxVVT6RjUsm3ojdi
         J1DL+z65t6fuGvRP4zqT/ipf7w5Ee0LysnFTgz+3Y7i2aSuwmxmJW4yO+iIWCcZuxwXZ
         0F42Ss+LZjIUEJfBV9vSOfCxD3JZuUO1s+Z6qGhcoYLvOZUnv2aKwlLqQnYyzTMooo+Y
         jKgQwGK0tcHPhNr9xy2d1VE/PUkqVjVjtmHo2ow2MRk0iLAdlyKJi5Mcuhb6uKUh3mAa
         FEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160948; x=1797765748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdpbk6zm4Yx7KSuSCQ6CHQKwROGm43G0r4dUM/KvUPU=;
        b=W+bLlMQLNOhXb8F25HoEi1riCcSDzdWqCQ44ROqj+aTZv92tJW/LIfP++TwEyoh+eL
         6y5+UzJcO2GrJY28+f/m9fByXXcRGYLm2BHbQbvsY1WXw9dex6drvR7Vj7LAFac5+0j0
         gygYqs+IMJpZjFuIcAg3Sxj2RtQyu8fNRXbES+hHnFv9ADaTkYcvjE5ieaTxWMjrtzYH
         mWP4XVfRuk55xL7PcIm6xzAURbgrZRiwBbATxKn7/IwpsG17gKPT5BNndYh8v6g3IUCj
         tMiM8dm+r+pTe6885CCYQzv7NDtseTeid25yrxhOthXUh8YRDBmJthjHvviVqHjiGDkL
         rREQ==
X-Forwarded-Encrypted: i=1; AL+hErEA60/RselkFZMsQNWCd3y6ggzY4QhXcOWkkPppT1/T8e/NJwc+kuTI/q9tK96TROFUGkfLqFljCd8G32yrhTg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HdIbolAsstefGqqTVUqOz1lvzBS3JBOQt7CUYy4Wdh1vLnBO4
	ng9yQ6wpssBkvddx9DGO6Ar0BhLGPz/D3ufTNASVUlYEKecYdlELM3hD
X-Gm-Gg: AZFdTZePcFZQAtnPzG/FH6j4i86wrE4Pm92RmzZfO9Po+EqMuX25MNk+81gIPsfcX/9
	enADFdXZo1Zs1kItIAGgN1DHE5IiGrrzCSA2gh8BwRjZqBeeGYpx5rLqaGYb825xrSTtrLF/JP5
	8YxgK51qY1Y/r0lYJcOXVyqHUDhZmPxPmW+7mup2oyGmWVAT4d2q4XN2f577z2sIfiOzoukkAe3
	mWqVUHOQhGdOqZ6IGoh29nL5hKHIxQ0zEwtAyD48/F0EkfL6uZe7glvkKH8gr5IUqZdWJOuP3Zw
	3pgNJTi5vOHZplbszjNfYJdLdsr0m5lkfuX3Ffg19dEXopgc1sipj2pu7fSRMkqxQDy50Mh82ni
	2z2y9DRX8jZUEFW4ChorM7LVFViu0wx8rzpTlQ9xqtl8chaQugVpeFiBwe8WMX+yhC4e0gWQ6sm
	Z7OnSrdyXnFckksaefVybIksSWgmyr/ZZMOnJaFT2j+lHKjMmDqKTywzonIax6HJOqjWVPRgi2J
	1RWrE9c4FRH3j3EA7GYY5G82Wx814lBN2JFS9r6ZAuWpt3DlSiw9IWu/4Y+lyB+8CY2Q/IDnWjT
	GMrThwtFmq+TL1dhbX1hoDJ3rUijdGOeLnQk83VIgKc2wPl+DT7TXQ==
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr2596606c88.3.1797160947629;
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
Received: from ubuntu24.lan ([2a10:8744:55b8:8f4a:ff78:50cb:64f7:daa9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm13976327c88.15.2026.12.13.03.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:22:27 -0800 (PST)
From: Yiyang Chen <cyyzero16@gmail.com>
To: zxyan0222@gmail.com
Cc: alexandre.torgue@foss.st.com,
	andrew+netdev@lunn.ch,
	chenhuacai@kernel.org,
	corbet@lwn.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	jstultz@google.com,
	kuba@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	maxime.chevallier@bootlin.com,
	mcoquelin.stm32@gmail.com,
	mlichvar@redhat.com,
	mohd.anwar@oss.qualcomm.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	rdunlap@infradead.org,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	sboyd@kernel.org,
	skhan@linuxfoundation.org,
	tglx@kernel.org
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Sun, 13 Dec 2026 19:22:20 +0800
Message-ID: <20261213112220.533100-1-cyyzero16@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Zxyan,

Interestingly, I have been exploring a very similar approach at
work and ended up implementing a shared-memory-based solution
for fast PHC reads.

> - Is the fixed 10 ms default refresh period sensible, or should it be
>   derived from the PHC/counter drift?

One of the challenges I encountered was the relative frequency
offset between the PHC and the system counter. While periodically
refreshing the base timestamp helps limit the extrapolation error,
it does not compensate for the frequency offset itself.

This may introduce time discontinuities when the base timestamp
is refreshed, resulting in either forward or backward jumps even
when the PHC itself advances continuously.

Similar to the current proposal, my implementation does not
compensate for the relative frequency offset either, as the small
discontinuities introduced by each refresh are acceptable for our
internal use case. However, for a general-purpose interface in the
Linux kernel, I think this is an issue that needs to be addressed.

I suspect that addressing this properly would require some form of
frequency estimation and clock discipline, which might introduce
considerable complexity if implemented in the kernel.

This made me wonder whether the existing auxiliary POSIX clock
infrastructure in mainline could be a good fit for this use case.

Auxiliary clocks provide independently adjustable software clocks
with vDSO support for fast userspace reads. With the auxiliary clock
support in phc2sys, an auxiliary clock could be synchronized to the
PHC through both phase and frequency adjustments, while applications
could read the synchronized clock without a syscall.

It seems that this approach could achieve similar goals by reusing
the existing timekeeping and clock synchronization infrastructure.

Thanks,
Yiyang
