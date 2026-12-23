Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998795;
	b=TfBn/48XFR57VgyFJZPyssZoJKZXrj9YIGxi1PKhQdzInE4F0pScd00fP9jQ4lv+jI3W
	 M5Sxs4ErhFOYeHBVvhZjfHhtUNm1c31ls6YWX6i7cbaNYwYBLVaQQ9I+c6od3MIfYpInk
	 aFV6NzLRisqNWhYreidwZe6OWwt2344QJFY5t9FOMls+Bc3Dr2/cJCUT1UwKrmJLn2pKt
	 fM/oEC8ouiwar4sxd/rQ0YAgqIUR+QvfUn8uGIBmgUVadZtSMwu8JRomJ/gp1UhDEQdJo
	 gg/IkC8Sy/0bjfe5Qef2MChW/xgN/VblHDDxACpjG0s212kavDtS/YcrNVEuHfBz+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xKWs6xXAks7ssxCcyJLH5k5LBdKwJ04m/P1o8tdInmc=;
	b=dV8wtbaxOImsA7Y4/GUiJdMreO2WpSUCoyxGqyODxdnwY0OTH6Sto4MPvMvxd22HR5WS
	 pQyh91iAalLu6pDwLavc7dHLxsoS5fFhd8kJ7iRNGUGSgyqkI3/KP0jCvTPDAwPFHgYg2
	 +crrNvBETMwQFp7HzP/iNlNk4YSxGEV3C0HuVlSDW+8BGtwqtorkFGytYpPX4uJdLuywH
	 qLccScWMBlzNB75jwY/nEAcBfQMY+tXQRoCRAhS1FS3tuHROgNxuTJAzjOpQ6i9CdveuV
	 xEXF2KTVkI8bSV8F5hyLQzc6OZTAW/oGeQLBklfCZY+QaFmTRX8MHSKkWYINRZuWnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/d5C3P0";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE0B606A334
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 04:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE0B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/d5C3P0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso2602551eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998794; x=1798603594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKWs6xXAks7ssxCcyJLH5k5LBdKwJ04m/P1o8tdInmc=;
        b=b/d5C3P0PLL98p3brfoIbAZ2Qm5dPYshRmmTCudewqxkqO0eS02CuUJSl3VgYl0yEz
         v5BU2LclHQt1qehnr3t0jbRSAFcgw6/D1NQDMWvClnzbTCqi3b7LpqJ2aC2yTwySmBHv
         +ND8uqNFqibtnhkNjnJSG5QlLSsCNefBHYBAs2Gki+2YsxlCT+ex1oteR+lAsZQcezCg
         bVn40zlFNaVjo/myZ6DRkYzMQqG6VaUE+IZDYFLO49+aYW32EC4sTMJpgVGnfmyznMsF
         rWlICG3jlrw/19jYkiYrMTV3N6kafhJA8Wg0nxpgZKfL9jjM8HNvxCuNboNEVqhKBbYW
         1cWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998794; x=1798603594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKWs6xXAks7ssxCcyJLH5k5LBdKwJ04m/P1o8tdInmc=;
        b=PHAD7BKoMLCrHl0G/h9/d68XPWEYpvtKeBYmlyRKYJIcb3yleB86AUeewQ9NjgAS/K
         0Sz5QLGz5YLpo+9yuxUn7CFKgY0UPXYRoXfpIIlXHvMlpcyjFrUBTl0a5xjPo6XK5Glx
         2t3g3k9zq3dX+7En1LBjd7BS/C98kxYgSmkXUfHE9PTwWeTKB+o2jqejoV7tkR3hlXy9
         iHVHT/wDyHNh9lyVvkYCNc8hYX2dq6SQjVFa4HQWEbBpLeCBdT6wcZiG2IsIPEDmm7wM
         NOQg6XCU4KU7dbMQeZrNbk419I7yM/BM2xWWJk1I337Cg31WtkLq0g0+MmB22/baE7vb
         9I4g==
X-Forwarded-Encrypted: i=1; AL+hErEdqE9pwSSuOtHPbMMmWLMzKR4ah0n4TfsryGq7ROWrhYIjq9n6wth84IgLtiwRP2Ngh0sq0/3q+dgtbsfRwKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1+kI42OBCij5QH1zMIxML0bjrEM5779L94M+VnQcUTQnNHrXp
	IgN9xN8a9r/bxS0B0erzjxvypsSqBpKQrveVZq4CK4ojaB6/03cXFehY
X-Gm-Gg: AZFdTZfDPzRG8XNNjc+19qEiMvSXmM+ai0jycfLowr72Qyk2gflu5ZV+XaJN4Xc3kke
	Sjvf1OLkXsWIN417wAjUvWciy0GNVZYl+Hdp+iXeMzHkjDe/S+vB6cz4vz2rpINVGAFEsas7Kgj
	/c6BC3zvSj3rf8P5gBZI4QpwXmF6O8ImrLRIQCKLyQP9IDtRA1csL4P3WfG+yfaAcX9fIpjniI8
	yIwerFE6mZL4DYstp4kTGz/nS8htDdOW7aLwzLilGY88/ZZiLAfHrQ6OAfG3ZqtEHHZdv1eaQ9C
	h5glwoYPVaROXSd49Vw8IlHCXxOJ4hdujXGDCDrwqadUQ65Ebl2GqbilOq8slJmTxAVw8qWxlj/
	siOCWs0B0oWOLqYmuRwW9BXNK7mck8C1X4Ha99Lg1ok7IPWGdhAARXcaL8QOePtOPMr4Pvls9rx
	/UVCxu48/6rizHW38cU63gSvXFy6JuEI8AgYL5hH5R3n/QjI1NPcfrqDVfxA4lat/8tTEmAOSRW
	YPHIgaoeincMjXzybZiJPT/fdrUYOniPzz2CidDw6SG+ZCsGwSiUjk1jm5Kb4TjCoktaEz5q6X3
	kmL00hfYx5y++q6HuTpzLEQBwMNKI9UZaWne0aSOhMrCqldNHMLL+ZOs7Em3W3MguBi15mwvXIo
	yNQi8TToQFbe1Oiae84TFEQJau91Dv8DSjQ==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr5503380eec.19.1797998793627;
        Tue, 22 Dec 2026 20:06:33 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm38539205eec.1.2026.12.22.20.06.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:06:33 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v8 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Wed, 23 Dec 2026 12:05:17 +0800
Message-ID: <20261223040517.29028-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179799675537.179043.11884867277708005544@kernel.org>
References: <20261218032832.26394-3-ilskdw@gmail.com> <179799675537.179043.11884867277708005544@kernel.org>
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

> [Severity: Low]
> Should a missing taskset skip all three cases?

No, only the cached-route case needs it. v9 checks for taskset in that
case and runs the others without it.
