Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348473;
	b=np64u40LBcBxdEIh24xtkDrUhmIMoJezNzZCuPc4LUf1IlpFtWk21QLCZDZ6GxmyHGbz
	 DNMbtknqR1U1Un6Wg7HWSqQBVsu+GZvRymaDs4mXxj9zdPmUKW/VfasfB3a663ztMkOBA
	 eWd0lOmouYoFnYyt5xFlYHYKuTYx2jXECvjS6ij55BkFqA9ppT2RFnPMMULlHqf7qIzwr
	 QGNBuy1VDBunAo/XyzZKDOnc5DRc6YNaXKqhUFkzLS7FLtxz/25fMjki7DXbblqU3Kk9O
	 Uf/n7DO13Y3jxpm/hCp7TH0nPB8MxPiKqyrEZuYeKYzKyFI8T9gg7ekHNedLOTAZP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AROObXy3233SLZJNtMF7NLJg8jEVB9kd7mvyYJ5A5h4=;
	b=re8TA/NuqWFyNuQUoBk67EIFcwXzHx2Kc81XcDdTNWMk+VzyvA+qAFaTf3EUMzo3D+q+
	 yKHHMA9gmlNnmlpu0NBHqqCDeXSc5mWlNJGMDuN9PystXhpRnAucRRbbHZIsPPt1BitYd
	 0nl/JstQA9udiFEv3ekpSZb5rHuZerlIc9PjpcHS96BdEprIvAIqW6EeZdu06PjtSKNoj
	 YhVzhxa91lMtSu+QuFWnYwTMu0gW51ToGg2sNz4vGyb26x96LlnzVcpHb7lYU7lKPmKWz
	 oKX74zSsnaDOIRUeQj6au3ac6ETc5LoArbVc184z1lW25g0vdjjq4hYxW7LQaoUJ6ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQNPEnOs;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A6E606A31F
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 05:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQNPEnOs
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so2481853a12.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 21:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348473; x=1798953273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AROObXy3233SLZJNtMF7NLJg8jEVB9kd7mvyYJ5A5h4=;
        b=sQNPEnOsXLXZjP+pdW/nFBfiPhK7J+ddH1VEIxOO2k1S1tP7ZVnhgtq7cdVTSBlfqh
         QvCOcTyy6r9V8nvuhnnLKymJsAX8zyuOywzl/EMnsS9rVR3eh1RLVOxCcZ+P9nKQwewG
         1Xf0Fe4jPhjafHyqPELcGwaV1w2fqbNShamSRoR4X4Wki1Rv5+54T1ECmpQdckNBCPcn
         dljWLBl4DMKy+RgIgudSYWkChpVvyeo98OyRnZQG6QFpcQTcnhgKKRO9EtCtOpASNk/2
         gY7WpZvNPbhO/VvGbFgjT47ZLAU1akHI+J/MP6P4lC/b1BkpZ4V5g0N/iph2Wqk9qB0K
         NReQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348473; x=1798953273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AROObXy3233SLZJNtMF7NLJg8jEVB9kd7mvyYJ5A5h4=;
        b=LvPQXyrhgFXAn17wliYasGB2+EuYc9vWhEDtVZZJ852YE1uZAJ4RL+XRyfPMSB2CEG
         6mrzzBUuhrRAEUEpTRPNuaIZxMi0owjKsMBqpI+FNnnHtnQ91R4cke7Bb3SlI+1zDmdJ
         b520Dfkf79vvyqqAQPfCQXi7oVa9OaDx32jmR7167KMI3Dr4LP0Nnbpa/xdlQ6vhozfC
         QB2gFXS3+cdY5/KwLUbZD5EfizbKPZwSQlsdhN1SdWqR/xseCziemP2VeRammwJ5+Fcj
         essfdt95GiZJbanStfoBwekFWrYZVYruIMFCKnUtrpv3/I2G/2tbC9hj7W5KO3btUh89
         VQ/Q==
X-Forwarded-Encrypted: i=1; AL+hErFIg2pKgZ085vuFBPCobuxlMJ2N7Lam0gm30t33Bc3BQVDIRslzlpc3tXRDe+u9/N7D//fe32tQudyokzbcvSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9v7tgaXJXOpRMbtMYZwB64NJkWPyxbDinu6nZQWrtLtyYTWr9
	I19+qru3ifKPZMkH2bLn4HwOQ1hf6qWKlk0c3PUjPr2Wkusl1MSAPeBL
X-Gm-Gg: AZFdTZdy9caZsdBC8BBdkx9tCrbHqCW7LEr94GVNhnrBFkY6G+qPD0l5IGkjgwqkRVG
	WCi5wVal3eIhgxLqS9uhTTKjGUNriuqPy4Gyt3QRfGWWt6R6En59AIY1CLoST7RHfm89qbu4d9H
	6mOPrNXpzCXVhKcRgaqS1+xdd3q1/VArLjG0jMxlPXpCBXQNfNnNJFuNAO38aKey8/y3o6KYDBg
	r/PmlMiSrfL4aVE9qpd4gV/wTOV1vUn8EA6vNh3MwzQCHYJrleK9xxEPGywz9Isv8L97IiKDKiU
	bGjhtS+fnHVar3bIcdn5cVWMKqFL+uUgskOoibW+xbI8J5Sa8ynZuPC7JwgmQuKLu075ntwk6yL
	ujc6qj5AbYYKmv6VuC4QHsgGg/yS0hKTOsoinozTn9jY20NvlsG7Ij7C5BI0DtWxn2MzSN5bZ5w
	PCF0vMwDKuM54SVaMYcuVjpzyC144McAuecr5OHOquqemHPjO6/UNY1UfPpvTLifeEcrzsLxQfg
	jKyrlx3OQOSmlWh63Qtfum25DqxFjDohC8v653GZQ7AdvBkNm04s58mm1G3cHr1MCpOh2MV5h76
	+vmCdxAqS8ICSx/UB7EJcNdxPydl6p7htpyfTICtz10XJmra/t8BUTq0fnlyBHoXmcEFBBZhrzM
	yLXEmIa5ihnQya7x3mchhtM2MP16fb14vOg==
X-Received: by 2002:a17:90b:3a43:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bbbb443edfmr9072686a91.9.1798348472540;
        Sat, 26 Dec 2026 21:14:32 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm3824251a91.4.2026.12.26.21.14.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 21:14:32 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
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
	idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration coverage
Date: Sun, 27 Dec 2026 13:14:20 +0800
Message-ID: <20261227051420.67818-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224100221.57222-1-ilskdw@gmail.com>
References: <20261224091848.37556-1-wangliang.w@bytedance.com> <20261224092049.38758-1-wangliang.w@bytedance.com> <20261224100221.57222-1-ilskdw@gmail.com>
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

Hi Wang Liang,

The Sashiko review of v9 needs a v10, so I would like to include your
patch as patch 3/3, with you as the author and with your Signed-off-by.
I changed these things in it:

- wrapped the three lines over 80 columns; for that, ipv6_available()
  now only reads disable_ipv6 and no longer tests for the file first
- removed the double blank line
- rebased it on patch 2, which gains one more case and a reason for each
  skip
- added a reason to each skip that had none: lost CPU affinity, no
  IPv6, or a failed setup
- shortened the changelog: no validation details, and no mention of the
  v9 discussion

All your cases pass on v10, in 28 of 28 runs and in 6 of 6 with
CONFIG_PROVE_LOCKING.

Is that fine with you? And which name should I use for From: and
Signed-off-by:, "wangliang.w" as in your patch or "Wang Liang"?

v10 also makes patch 1 smaller. It no longer clears offloaded, does not
roll back on a notifier error, and keeps the "via" device when the MAC
moves between two remotes that are not link-local. Your follow-up can
start from that.
