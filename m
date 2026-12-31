Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704611;
	b=WrwzhpEIhaWxyxh0oPnvxfQ15RCN+Lt2LW+Xkbwi5xFOGVOAGebmYnNS7y/aRmooXPTp
	 9MGmC73GwNdX/YVOPsgKqO6YsNrCT9hXHnA10+nE8OMZrUoo+tYYPasyMHbXQ+4tcN1Rg
	 fbT02KjuxhDMyT9nn9vEoXQkWi2lUL+W/jKlFTom5BOtgDtyBCF09o91PXClVc2BNjoWk
	 5AhHKhjmdFZc3ufrvEg/d68yfrg8SLvDLw5M1DtTTcUgMlnZ/bLpPu9sB5pCQJSh3at6F
	 1aWnLBN4VCf20q6+N4iAPs7xLGOzFLKZ4d3Wf7YCDwq30SEXwnZauIf+cj+yL+1gchw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RoEl7a4QHNezUYD57aXwV9BXzhJqApQGTlucmGPQUNQ=;
	b=m72AgX4k/Tbkun/Dpo8YGFtVdW7murJU9irjzhXR9OATQ4LGbzNAYkwR/lZ3L6hTP2rc
	 kpyLXEqkJE2z+P8kwgBZJ1iNaimM7SduQTd6ARHCQQY9eQ6sBluSzLyPZhAjkkf2tXayY
	 k/Qb1jwYYWBKBMUPJmOnY12dfvqpyVaex6pCFcCTigQyJpR2CCiOj9hSe53gj+/ovgGPa
	 Ps1LUwRGwG2soJB0PttXLZFEK1h9QO7bmwipsWbXZ8LEoWwQ8hpZJP7UxRGvvbqS3cQQC
	 32lhTpWG/SD/T1ALqFpCy7ktU9OQpPmJN7HBc9W4mkuU4+KZHzfou8lS5rLTG5TN+Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJcWot1O;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED52606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 08:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJcWot1O
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so4614323eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 00:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798704610; x=1799309410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RoEl7a4QHNezUYD57aXwV9BXzhJqApQGTlucmGPQUNQ=;
        b=BJcWot1OrJQtjYiJZIZJxxAi4pk/H7+8+1hkRzkTjookZrgVrlXdXpL+22+DKCqMlE
         ERgbdf4k4FbNw1CCJT9+VhABxIBPSfTcWhXY7EmsPhwN4GeW1BADJC7IS95mfPgqxLWs
         ulOVcdqiE2N/Ood8Rego0zb4EPp4+k83k8Hrk/chON5JLnKuEBGePzWKYoeSOGPVvgbp
         YTJWPqI3/cayM3KkMlKRVhNNXVkdZjC+K1vKO0dqOBigQbe3y6LnnSfSKczmr8JLzsol
         1xJjtz8kzLQZRsFvHsbNVyuiJNCZyRFwYvyCngyI8+TJ9hZiLcWz8wN0kTcSTz3dgevs
         M6aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704610; x=1799309410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoEl7a4QHNezUYD57aXwV9BXzhJqApQGTlucmGPQUNQ=;
        b=HK5w59cTveSnSNUNhSjfBqljKRVdorkXA0m8H4Sv64r78n4xnT2m9OIYDhXDKmVTWx
         Pl+pjwxnEx8UkZBmtZ/jHQvZvpRV3Q55gAABEPo4nIKbIZlGHhAOFsPCBX56ERtYN/CY
         ScwFUbUa5PWSaQfv5F6z7q9LCFLZAVisI0l/dJLRvzRNvYo5++dMI2WphoUm4Y3XMGg4
         y+AiCLFdiBqxweqDXv0k8HMmGrK45/eV07htBtVJEAT+TF+XMLAM4LOstVYqImNs9Pqp
         v/W6F6+/TaV5OuSSPDi20dgHHiF/wn5EKWR2yQzap5y70H2l9M8ZVC7aEEmLQ00j1NQY
         ibsg==
X-Forwarded-Encrypted: i=1; AL+hErF5KVLQ6atCnbvNyda/kxDrlEjktX0JwGbMLhLO7EUT2BXtyqdOLJpFjlhkKn09eVOsZiJPSPrfIUhYnBWSde8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgy/CCG0YwcpuVM7VNr0QXUKsTrbuSlqRI22TbTg0cWRW4qKMs
	CKToTUq/aHLV4unGRQy05SY6Jnx7w1qAVRY5wMgwwnIOjxgtW7ej8pr/
X-Gm-Gg: AZFdTZepsxPIBThuFTLY+h7MHF4kZ2+1zJgSTkaMRytFcCtWGJuFsHMy3QB6qukcyqt
	jKA1i5GBhPJeLKY5A24+izt6xavMXPbtbgPhbO/2szQ9AJPsB6mzve4DhkWWwhgk8gBKcisWQtE
	0Bp1CJcH/dMY3AIp2N+nXzcVyGpf/p4NF/5GmBVxaFuNTeK+oFz4PhrNP2GoD4QdFEx9OtTFvce
	Zuryojalvq7RkSK9ShwgsIC/dbFrBWKUUvY0boWnrljmWNm7wji9Y55yhAyGWgewfvgW/SjxCDe
	cS9NjH6ugXcIiYxX48OBpDQVluoXIXBWwBG/E/fDC2luY/GQwFPbh3Gy2YdFXzma9t1c2NvwiV0
	qj60mIdZfh/M6xhyknP3aKcFDuy/HHg/eBw3cqRr66RCMWoiFU5s1QaPsFV0+7PuHNR7Z3j4inC
	IxGOe72fpgdl7aaRxc8JBU7ncNPGtP9OQ/h26RUJD/czqxyUxRbg4k49hZtH6nbqPhbdNAk/dRN
	PLrH2+ixw8yvKwhfAZrmuH0Ts4TrIs4/1JDseuUylTxXNO7UuU4wrzui5bH4dEAxUJ4ayUuTXDd
	LLQjJWPinaZXbgDDZ2F1wmGAT8MrEWgcBSkZrF2x4GqVIfIes+V9Vv60BwdYoVJZzQY0l/gBrTv
	9IMjAL84epHe/3OYtjV4GKL04LYVN5E1N81/hYB7j4gd8lyyYeh9s
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr41672769eec.20.1798704610187;
        Thu, 31 Dec 2026 00:10:10 -0800 (PST)
Received: from sohail.tailed9083.ts.net ([2406:7400:125:ed4:e521:96be:848:1c81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59332968eec.9.2026.12.31.00.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:10:09 -0800 (PST)
From: Mohammed Sohail <mohd.sohail.biz@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 0/2] icmpv6: Keep echo replies in the ingress VRF
Date: Thu, 31 Dec 2026 13:39:49 +0530
Message-ID: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

Please review this fix for kernel Bugzilla 222148. A ping can reach a
local IPv6 address through a VRF, but the reply can leave through an
unrelated interface in the main routing table.

Patch 1 keeps the VRF for replies that do not need a scope ID. Patch 2
tests the case where an explicit rule permits local delivery.

I used an AI coding assistant to investigate the public report, draft
the fix and selftest, run targeted tests and prepare this series.
The tests used User-Mode Linux at f69035c81d74 before and after the
fix. The affected files match net/main at 32e1a480465c.

Thanks,
Mohammed Sohail
