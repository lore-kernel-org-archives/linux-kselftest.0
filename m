Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348461;
	b=RkRUmn94D5YRk//dXP05cpfOXymCifvXAX+ElicnSjOqcH4Dnz/vNdDiSNis3smIi0e3
	 tL7WEcfbOMuTdemQnWHpet3/hv87nXaD/VbOZIa19lr4vt/FAvjhbgmjZZBIz22zHzQJv
	 iqNjiqCmpuogIMQSYz7r3yR6MMOUijYWfoX+0yMY62xN/c/+XsQWB1qzqQzW4zTBrDoNV
	 9t2eInVTUISRIiYIXdJibc2XMuUF3sxkVxH8CJhR1t5R6QTBoXmr/YFPHLc9IP5JxDZjJ
	 qW4zfGcb0NjXypsvTu9qQElmyFAB0Say80CGL68pA5PYXDcMDfgGn36rem+5qBJewbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PZSRkiAC5JvmdfESdtPxsQmnRSgL+UQpzmA4IE/Dbfc=;
	b=RF0sJ0Vv2FLZpmpfa53hMWTTVK6gvf5rA3y+13M2vI8xCYRisofTGFjqQceyZlbACeHN
	 z+WSdJQ1mKER3IbIh6+l/rGUQFpq+xQGj0xtki/McsPbzF/3yh0PKwe7fgPkXSRvDuHKo
	 Xxc+7qO4/qkm6wLiwuWXsGpiOYtUhkaoPcQPXjBAEDs62Ck1uZ+5gkq+BftJvqQjCQvTi
	 N0F4N405pmewgEkNPA/spDC7k61XmxP5cv9jfBgd1/Bjzj+kx7sZMgy+XBCrgB7OPsm/h
	 3m7E3H7N3vLmHFFdvvR1rz/SwwHzYPQV5FnIWXZiTdeEuViZrABuE8VIDH7A5FoUbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DIb/uFiZ";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3A6606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 05:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIb/uFiZ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f717c964faso36075015ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 21:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348460; x=1798953260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZSRkiAC5JvmdfESdtPxsQmnRSgL+UQpzmA4IE/Dbfc=;
        b=DIb/uFiZmQE6FcSwBUcWkDb9CNSQR2O+NXmOhHhVEnQQmTru3FnWppP2hYx5hVYL3i
         XV700J7a8TNFF3IwDeSQ6gw2qZGXoP5A+44Mlq3ifoGmtpnEXkxgWPURRL6pQLClUCOJ
         1ZZ9vN0kn9z4XXxWzcEfoVnXh/gV7b7mDa72Qcz/qpOuYcoYRkeDFS61PP+pRcgMki+c
         qd8Zi0Sb4ofImeazxLli5Rjldu7AHZrCcQ7ilB+nqLoSEUA3uaIq+8AsYV4vsDmUT+Qt
         D94A9w4X4KOlvjNuAFOiBnQjXyEuDflZrR/JMZSlC5unFSs4lnGaeliixWdzAYiuCnJ4
         tg+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348460; x=1798953260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZSRkiAC5JvmdfESdtPxsQmnRSgL+UQpzmA4IE/Dbfc=;
        b=BZpxFn9gaWmWrVZ3+iMiNGopY2oMJWI1Z9d0xycEQpw90VHtzZA6OBB87fuWIrBeju
         1Ts/Vasy6M6qJoNxQ5E31DQSiP2uTBHX2hO+nyzAV6n3jbj2h9h2Zg7NZettLXKfrzVb
         iaB/JzpuZztOPUjZSR8tDTYVSk2LIqabavOzJLnvCKTATeY1Pt8F7MFjTwxGDs3DowTN
         5C9qNU03/8Qrbg7Lfpu75xLVd2vGyhG7bstRB9EGYRMWIj5Q8i9dRKvCN15HOnt4l4SH
         OyD4KRY6/OBnJHdfSkn6hsMG6An50EQxVwjbrsHMTRg48vsNnCmae5xvy6vAaqFevd0t
         cO+g==
X-Forwarded-Encrypted: i=1; AL+hErHZ4bCcGLsuVxXAESxafca1ufX3d2tfclcLLr5PH+BKXt7adyey1aauy/9yUeiGygpOWzFRRnXeTqARQiXyooE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq2EoJYEF/UnXifS6qge2OqXtPZHKLn6PH4yywSIQRN8RuUDH5
	ARgPnrIp8FaJh34Oiavl12ffo8zZUzbnNEFfFfQxCTCLAMWZUyIm/Itw
X-Gm-Gg: AZFdTZc7Ve2Uix9vRMhp5mK22SsjIjzRjV1IOj+9r2xYNw/zffxv0kNkBf9vxtJeWvB
	P8mLeD95dXVXB0/KlO9xXTocmRsVDgyIUdEp8CGV6iiRqgy5+71jA6oBTWzvMv4WoxQtXSOhPK9
	kXQuZm4sw5O8JpEK1F5ZUt4e6OS9qzrRclPbnkabRVj4WpDFysDFkUXBnO4YT1FvSyH7XZH23Ci
	fcnKifIyGMRW6JlC7UhvCthen2GrPVwaoSYGJdH4rNZA2kbyy9wIvx5gjqsoki+/1q8fOvfVqrB
	CJpFM04eyFydD7TCSjVy3RMrfhvq2DzelnS/7YhGM9fGRRfrX4OnUgL+qLLXHe8a8FzHJNyLgna
	bHP+9nbUXyaxQ50O+NP1wREkv70mqDd1+B6rz0Co5hpgb9bAVBJaNQCrnAFXgDlvlnwQW4iDY9x
	/APudYFaEO/zFEhBgRQOzOAtL2fri8/XVc7pYV7F5kD+bJ68Qn8E9a3WXL848/q523poTXXDgwV
	Nep28xu4NJHoHLcb219nTBxdW4u954MJ9V5P/JdCrge67TYtz/TZwF1Hjm3Jm6NIKdLoCUl9vNS
	LKB75/++XooHEFPuJTct3na04+01LUIgo1CUUwkwe0UMJE56hBnzqiQ9JPG950ttDemAh30oR5I
	HQhNGVVPtzHMhYuzSj0GLrFmtmdtNdBcnRow=
X-Received: by 2002:a17:903:9cc:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f7723206c3mr172717885ad.29.1798348459921;
        Sat, 26 Dec 2026 21:14:19 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([223.119.20.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm103759295ad.44.2026.12.26.21.14.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 21:14:19 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev-bot+sashiko@kernel.org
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
	idosch@nvidia.com,
	wangliang.w@bytedance.com
Subject: Re: [PATCH net v9 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Sun, 27 Dec 2026 13:14:04 +0800
Message-ID: <20261227051404.67384-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179834534396.179043.3040583475946831706@kernel.org>
References: <20261223040634.68930-3-ilskdw@gmail.com> <179834534396.179043.3040583475946831706@kernel.org>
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

> [Severity: High]
> This question is about the fix that this test covers

Answered on patch 1.

> [Severity: Low]
> Could these skips say why the test was skipped?

Yes, v10 gives a reason for each of them.

> [Severity: Low]
> What happens here if the lowest allowed CPU is offline?

The test fails instead of skipping. Wang Liang's patch, which v10
includes, picks a CPU that is both allowed and online.

> [Severity: Low]
> Should the script check that ping and bridge are installed before calling
> tests_run?

Yes, v10 uses require_command for both.
