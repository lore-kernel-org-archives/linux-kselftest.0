Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492509;
	b=5lrF5tWQoCYLuwUMKRcRe07t2/a2Irkdhja1CWq3LoRLdYTQTEYb/0KgAREeGHug6+rE
	 hyrWcmLU/dsRbKUnMjhgVZtdsCcTc8b3avuZ+J2lUym8JCR6gW1cs3/Tz98b8ycyeOjNs
	 MT1JdkEhnQWB/2f2lmhzW7zsxcqhMTxwO+mTuMLGL4x2rKrLwsuuQg5HsHNgPm2LoYMzc
	 qlESz5wuCHxU7BoHsH0GJ+3iH9i05f/XN8ei5LMGM9tgWU4KNNiuKrBkfgPnlsdt0IZPM
	 d8bkI+bIr5yajiua3i7r7fcLweCz/WKr8BKPepwTin4gdGn2QkhFDzPsxUCa9HkOT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
	b=y1Z4r1kDfQXiZhxSk+Oe3O9gtems34wU6z/574j/oe7WaLpivb/D/tZSmWmLm0/+RokQ
	 MCewbvQt1+Aqm9UbiEMy/MSxhZRUTZrb9bs/DhX1sRiiyhIe4RZk6Ugb2b6c57XJNUU1i
	 R6RagZlLrVqKw8vrVMRcBAzfS7MxntlCVgtmnGpCydeVHHQeSgJuv642OUpFGUoZuDHgG
	 KqqEc0q1lGt/JedwcLbabL63LSKcvGe7meU3WQaJPY/54ppBYYhTL2hlMbRbt76glcASn
	 KRC1Rr/GH9SfykTuFB1rwyl7FIVn6WdRTmgUFu123eJE5v4iIwuOi+mwsv8GM9M2OXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHIPfLNW;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03B0606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHIPfLNW
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde1479f76fso1114272a12.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 09:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796492508; x=1797097308; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
        b=BHIPfLNWofVYgKM5SnChp0N6TciyNgauQR1IlHEuMgA+MFxRMs46I8WwCTSbrGgGke
         PrtGqkyf+GXyHUunbFrAhEta7d0xgKPPBbdTV39asxSWS1CoMTFF+mlIefs1PtZHy1fN
         c3Sjp0fOzSzPPLMPo8oNEndhuD7nxAqWfc21g8rhhr1D4R5+mGQfABlw/uHGGUw9O+Ut
         MkHQoPR5xpqiFNRQWpndWjKGwwU8aHOncPkdrAe5WAqhsHIc87Em+os4A2/+I7wc+Qe4
         IdPsUtXe0MSFdQ2kFwLBdz3dEZAP9o/9bYfECL2Gi262HwNYVKZ+iTgsAQMwxVqGvSmd
         iJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492508; x=1797097308;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
        b=sU+uVnGS4FXmtgV3yJkYFyKuYbi1fFDY7a3bFv6u+yA7e3PNN3+gDSRpuLCuTziF5p
         eoEPZjhqtUvwUoMkcWg5OLQ1zjtLZqqIXhlOK48bQufUhY02GaUvea+PMi23pA9h0ZCU
         Z/L+mVn/3l8OsbohTZvJSrZYcQuyJ2a8lFl04Q1UgQh1KTAS636yyeqOMGfTTdpCZgks
         5+8zaSIBHAtmnu2yzwc5X1P4DHDPv3WD+loMhW5cV9aeLf3fdeIhUJ8IJVchwIKzYwfp
         lvblsOlDrZKGE1Aihl4oq+KIMflsWEdvWUyAT4p0CYkZuzO2X+F9vGKL7QPrI/ZooYG4
         OLuQ==
X-Forwarded-Encrypted: i=1; AL+hErE8CrLyEmuR1T4W0mgQxiSfl5Xf68mX1m1Je5LlYiVPQSn/S/F4FjaZYmbRF44Mb5Dsrw8iIg8QY8M4NxU+ZYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7UBudEeJlO7WZHkNcvg5oGvbdjaqpSLJK78AHSzdJc+adWOX1
	a/esMtQn6Ohbyem8ACwKJD6+wqRiYGBSBDLr2UwKH6B+vkdjEi+vlBkM
X-Gm-Gg: AZFdTZc6o6liFTlsEOyphqx9zF6+WiFncRacTbls5s4V5GRg4gtKvBbbvZekfpd6FtW
	DTS+xPJf2W8HA7tOiEm1SG8b9Tnh2o2w4qMeLmYF+ofwqT/gyK3Qf9dW/BAaKUOBfC6+Rq8jcfX
	EtefSuwz63Zzz6aFuNH9rQGdeiTbLlz9zKOL8taLK4QuFLK8xFsto/gynbxi7aAYShAy14aCP9u
	Wgj/lFMNHEix76WijdeUx61cf0QWV8esBgp0NfKMvi5xfLoSqXaf2P1EKei5AzeynIZRiYD9VBj
	evPBjZ8gY9Vi+0dIfXwMqPpUvmWQl5m7Kwc88rFNbQHYhuT7o4vqPkMnDMwjev72s1f2fakg4Yh
	ldsQaTvRolGOxbb+YflFLOQK1xQUKBOUoT0sLgWnqCgbAGSpyLEXAs55bsJLmHTUIVTqI5IFPEG
	u+DUvmiFGdsKmTox/VE13Shjmy01RvKTo272o0lmnWZSW4U/f0s7sOUgHPf+qsHu2bN+Q/hV2nd
	lCg41lkBmjh9HkqASWnYTa7h8Bfl9xlG9je604L9mBuGnpl/yw4ndlF4rDVjpNkCm62TzubkP2q
	rF1OueRPEZpnNFu+Tx9rkFBncpieLqXByYBPNjIpO24O35GGVcczvZT7gl+71weu7/9JINmigOB
	gwwGM6sbFURir2F3ZCxrbswY435sBprs4iFUCPQUHzf0UxGDy+Nsb7PJ2
X-Received: by 2002:a17:90b:5886:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b5e0699913mr5502984a91.56.1796492508175;
        Sat, 05 Dec 2026 09:41:48 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm2629213a91.2.2026.12.05.09.41.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:41:47 -0800 (PST)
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
Date: Sat, 05 Dec 2026 17:41:47 +0000
Message-Id: <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
Cc: <varunrmallya@gmail.com>, <kc@kcsrk.info>, <ngs@cse.iitm.ac.in>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <yonghong.song@linux.dev>, <memxor@gmail.com>,
 <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <axPUDKyHAFXUXdp_@x1c>
In-Reply-To: <axPUDKyHAFXUXdp_@x1c>

On Sat Dec 5, 2026 at 9:06 AM UTC, Pragyansh Chaturvedi wrote:
>
> [sources attached]

this is not the way to submit patches to the mailing list.

pw-bot: cr
