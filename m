Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576105;
	b=jlTRFv5GGaLDLGx/RCe//doHulXCt7+5KHXG6xpmwpDrbsfFGFnt1I6GgOpF0FemkwGn
	 zxJSriEEEV3py9DNJz0De7wuAKhlpcTxh8XbhIlePwpBWAtl+xtWd3TcIrz97Rb6mJl1Y
	 +US8aOE4Mwa3y/uag/YZjTIZikSEkBm3BcmY0GoLnbm1IFj8641rEoEf/5MPO7SAJFads
	 vHMTowwfVRDPrRPVgwAUjKCcPOLloGBrXoWbGn0ZExOLYdGVR12wYqjouO6VyTXMOBb8Y
	 A1QK/W9HuHwGAMdrlvEt/c1TWI9SUwy9Srjw6eu8HyMF+/9vwbGVm8ayWu75C5IpKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
	b=ZE2kdyEOL1vXzbB6dMKNquvKPJEyHc4hu8QSrJbL+Lko89wEykFVBLFH9A+Rqmoi/2z/
	 LX4YHA45ErUIAAwgNxIqHXHMb0itTX0+NrU3KMBGgobI3YJ0aC6ymzmP53qmc14JcUSvV
	 8Ynv1xYZFpO8AYA3Sh4GwJaztcW6UIE9bkIR4DghSUamLuHNVtkbhO1XFMf0VxCTPaVEF
	 33wOvF7IJ+73GBfikIJBDF+MwjHP+U53/aLftMcpYt0PwzJKh10dKerLplVWYUZD8nwCt
	 wMbqGkhNSWmFiNEJHJlgykRnabJPVzvgiBdeOJ0TxNR952Q0ji9gzC5gyLeH4znGhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CA09cPDs;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3932606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3932606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CA09cPDs
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-67dc3b0f2cdso170022d50.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576104; x=1798180904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
        b=CA09cPDs4WTuQpcj8CBt85hEDBPfvv2+yxUAduQq1lcfNm/X9uO5rcjBruiRG8JU0y
         A2zw0guqLhw1xKTR738dWk2ViKPLKpYid8yIt72Lw/Lw2k/ofnwsnmNAeEIRrXS/KLsi
         w9G2z320ybZk+yRGaQ4CtB+BvZ/GpcWHPMip3q2f17SftauB8Q4N5cXBxzX1uZX6fVP2
         0aP8XLQBZLvdf1BC2TTUQssJlKIMzCX5Bfya4Bnxp/ZOHE3Bm6GYdxh0mEGoUn72SU9K
         DqHEUdSay0CT6Wi2MQJS5NFBlxFso2QFnGYQtNeqwxehqbGKLWl3vfqBH2PmJbPJg6Kq
         abPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576104; x=1798180904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+7wIDDI49tA0zPlh0wCYFeqjkblOmTkmPqGajKibcs=;
        b=pocFTNCntZN2oZdK4bxvhOOewb4gWmoWguEs7OBQGoWbXH2L4ADI6/3lvV6vATkgnU
         KQj5FskkjE5qUoOnkJ2HTef+eEca7Jf5Eu9PbTc46LO14PGlVGc/3SyX4r4AA4xk9O01
         C/CtK+8K9SPN8HrUeIyHQSknTb4wS7k2OcRftIKvpfVCGMgRxWGgnadq3Z7zcDap1wMF
         gSIzOWrU0lltTtcV8miiJrhfNZdPf2dI/PUt2qpE8RlqX03+dkTx3D54/ayeGPN9uFsU
         iHz1D2vMHVeKjyMSv8MkT57lYC/fWjCM9/9jvNWy6ZIUk7oargVcT8p+InN9GOhO1v0o
         oRuw==
X-Forwarded-Encrypted: i=1; AL+hErGDhrFTPxYNejsnp9PXgim4fk4xOiAQF7VOMoj6k6VLam0uowKJWBaCXY6fidOt0HzcPpdk/DgWnr/xyEsg2L8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbItok6BZNNpqHm2tbzko8TFfF2WExSMla4c+VjWpkWRfWMKCW
	rHgZHQcPKTxUqjpwLRVzvMt685pm/CLsUa1b8cl9l/8A8wFMZNML/ro=
X-Gm-Gg: AZFdTZd56riBewCXncAb4OQ3Qw3Bf6PD4XzkiAUJjrnlGk1vnkLFEttSB2AV/RPGnt3
	aIt0MEa0Jp/9+eMsM979FNE+faSQWWxuEd7uB6YrBVAvv+XieAnMFkMojORq0a+EqyO/7rhQ7jD
	vdujtzFCkwIO4RcihUCMQ5c/Ub4OC3LCvdYEriJkFWvm9dW29GD0ze00Ond16kcEl1XeMjhg/mD
	Bvqc0/3p0sVRuSApdJJMLKzignnAmpx8BoGVJpRT4SDrsXc8zzLA+RiSh/qLRRt2k/iYy5IgkBo
	ovp+YEaw/ctCGn8iQzTJVvTKauPBJeJ0oShZbhnPlMdjuCBDCOZq3l8KY8eG/Ffi8rH5b3UTico
	pPcUmDCA3yVAJ+J223dOLWNeVIAx6mliW0U6IGt5HwcP9B4SPcyrV8cDcDmAIkuI8ywoI0vlyrI
	b9IYK7GNNhPRLvF1mX1q9KXwZFeqm/92CON5q2ORaVSgaYnTq83OF9PGIIUeJuqiBgn6BaSFtSO
	1Zn+q79c/XaZDKSfXpkAucqv3DfyyTe7L0xz4OTsYgwdhoKtlp5BgD89uSZYnh4J9EWtNxUgp5+
	5D7Y5kvKhT2ArBERkCuh1Z2tKSCqVMx5A67D2KXH0e+0D/6YQX61aVufwhok0YgZDkhXppY5FGx
	Kule1eykjYrQlBLSAHA==
X-Received: by 2002:a05:690e:168f:b0:67d:eb6d:746c with SMTP id 956f58d0204a3-680bd5d530cmr1593704d50.72.1797576104014;
        Thu, 17 Dec 2026 22:41:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:3035:1ebf:d76a:711f])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680b1797818sm2463492d50.21.2026.12.17.22.41.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:41:43 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Thu, 17 Dec 2026 22:41:41 -0800
Message-ID: <20261218064141.52681-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218022213.182914-1-sj@kernel.org>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com> <20261217205845.42772-4-ravis.opensrc@gmail.com> <20261218022213.182914-1-sj@kernel.org>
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

I will rename the helpers to damon_submit_report_to() for
submitting a report to a given queue, and damon_report_exist_in()
for checking whether a report exists in a given queue, in v2.

Thanks,
Ravi
