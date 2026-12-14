Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275219;
	b=wINnBV2EXdNLLQem7yKgq0RXMVC2GTWho5a/HXlF9ThjvTC4rqvZ4nQHc/6sjJOuQslg
	 wwleWfvt2htVYfrjI1a9ygY8aCmCiwEnbIwO9p2ZD9HnyPCLXMcsPC4JDdDAlwLIr7NVg
	 p/6hb8nD9nqiGU5dmXGbDSuoXxDhBUkUcCexU9gUZUTJmYF3FtkV9+kx8NoxWxBxcaHsu
	 nDoglf9TeP341s3M+3Y3ydrPiLhmvswi6FsjcR6zRo/NBX4thC9LSF+Fzeo0vPt6eXeLP
	 B6zNLMYxKyd9aHLWFWe+LgzDcxSYkR87CePs6QLzSaWXhTGu1mKMZevoS3ijNP13YyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
	b=sexwvTuj4j9fZlQvG9WDdA+3fZymWToc62NBkJM4U49rzYqCH+PoZyht82QGJTYXK5pb
	 6EHm0P9LxN44ZHo+ypO4GDYrXYrd69ha6halbrVNSh1yGjvUHbtezXxKmbxEXfcXNHuVO
	 B4IQ8W8uyQ/2sUc3j+KrnNZ/DWVFC8tFE6F3bDbDMbAXtp4g8W0/PnsKvMrjkOrU1eJqT
	 DiNjwuPyXYbNag0QJF6tcd7IvEzsgTpBFPgqg7grYGeVpBbdGusA0H/YEw20vpR9kf3R8
	 Jt3X1v177zEFqA6zZqCsb6K8XEVZwjzuunNst3EQmKHSjKZFwGS9b4XP2gTWePNuHRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpDKq9Sd;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE98606A32D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpDKq9Sd
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2122649a91.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275219; x=1797880019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
        b=zpDKq9SdBWGXgThmqJ3MgwKwvOU2C4zrYdwsTaBl4Cxhh3dj7PQYxG4zho95Bnxv1L
         D7KQ6ylwm2U8yF0a2M+X3m6pf7q2jyKNavUM6FV7cTzExcZ9yAiC3c6psD1Yvk22wQUA
         stCmD4YV+a/hj28NtF+6HOkszgBb4LWa+Yn9kN2w1yU1R1nSC6OERgCctTWVOz7kTvRl
         9LqlUwzwR7DYTwsozm8GS5DXaKo8l4t3RXvWaYxbi1Fjs1fWY/0VAY8/Eb9+xG9itVMG
         wRlpFAMF+LNOocOe1qGEbLbGV4zFE35VJBj9ieAxSwy5GWC2r6AonJ7Q9amVCtg6ccT0
         Wx1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275219; x=1797880019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqjHEQo+Xk200wQsy5aLXFS1nGQhpXfzNi2Lt83tCJQ=;
        b=cTI7YhloQUi3wDIrYxnHBYJOzPE6GlW1vYX0+ieVAYiwfeedvoerpy0PhXYcAr8otU
         i3iFh31+P56BphHGJOAlaAgSlKOTZEuSiOcN8RVgCDn1nSVtPqsdHpIcsUSLtceip19u
         aPMcBBnXxldlSJ+rmUIhggTS3LJ+SXNxV4NdT7fXbdjnwqdHOrWRVChePwDtOp6Ak4xa
         8aQ4RoI6ht2Lvbh7cDcukfxBSIq1bYALqunCpCpSgrE/8p56AIxHzywd95cVh0yH48+1
         qAK4qVbVTXUIZWVONjgXgfMMjseSF6ulqReJ9FbHGas0kpolDxWjR2ANRcIgBqfrZOUQ
         +bag==
X-Forwarded-Encrypted: i=1; AL+hErEm5i84JSS4xN2LwphRJe6+cS3ct1Ejps4H3YJEDdcmHhflBYPVRSquToT8QplebaprjFEgDYvzWKstDian/qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6gFUgu55Bt0o6oF75XkzPGjJLe2Q9prJ8gjn5b1+TWvNbDl0H
	gEmIAFQ12w/13Lu4hIqHu1cYPmsEjyFzUXbNIgMBjDicGJerJZ2XQQFO
X-Gm-Gg: AZFdTZe8w/rZMRRB4MOtxfxIkwe4BTy7WWb8nn0WtnZT5cXzibfdxILnWa0iQa/WFwu
	aWExSzy0rgCzm3poriNqW2ThWNK1FG7vc8aGjTZ0DDk9cmkH3YG8KqPkx0KrPOCHrd+K0F0N/lf
	Bj3QjS/szTr/efPjWJnKaPH5tJaBgzENdon7SwpMJo+CJsIn+r5SVNdYH6zzwF0dRW6DAvhIcTB
	KYHviyEyH0/wVSCZ46QYFjm2ON0jQBHItpJ2VkIS0P0F1iBhznyVGFCFqjhLd9xxpjfz3HOZiWZ
	a/r1MNyeqb4vu04GNxMqC7Bnb6ugZ5pKplq9GECfINljNkLBiJNCX2Bt1M8/kgKHgUekfgY1b7T
	LBmJQxxS5ZFia3HhLl5nDoCHeuwc2qujjIV8UzLkOQ46KPOKfX4bwztjrh391hU34Znk5tSX0Ly
	4v430CW5/mWjZXR4ah6z8cZ1SaGBECMwUh/AZ2mTK29FdsJk+8BwlwoX301E2BMTwUg6TWQQN55
	uTPDRNOL/+sLBHAvyKOBtIg/noSIpT9g1m1dJeeE47QTm5HlEcdMju71DZdjpV+YBiVc8dVhl7h
	9i9jEFQsJKaii3ooMO5z2KgZ0EzbM25jDdoVAiyIt7YsM3SuatmLJFusMnJ6pwc68Oa/jWcKYLL
	x1t84lXfhbrzBPAPMEl/0NSipIYkApw==
X-Received: by 2002:a17:90b:268f:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b8e03f7823mr6296167a91.5.1797275217784;
        Mon, 14 Dec 2026 11:06:57 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:86e6:5008:374c:ddd9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8eed2ba55basm746871b3a.22.2026.12.14.11.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:06:57 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: ast@fiberby.net,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	edumazet@kernel.org,
	hemendranaik@gmail.com,
	horms@kernel.org,
	j.koeppeler@tu-berlin.de,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liuhangbin@kylinos.cn,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	tahiliani@nitk.edu.in,
	toke@redhat.com,
	vishy0777@gmail.com
Subject: Re: [PATCH net-next v11 1/4] net/sched: sch_fq_pie: add per-flow statistics via class ops
Date: Tue, 15 Dec 2026 00:36:48 +0530
Message-Id: <20261214190648.9946-1-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179649826042.3148.1503525650306575001@kernel.org>
References: <179649826042.3148.1503525650306575001@kernel.org>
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

Please find our reply to the review comment below.

> Would clamping with min_t(u64, READ_ONCE(flow->vars.prob), MAX_PROB)
> before the shift be enough here? Or should pie_calculate_probability()
> cap prob at MAX_PROB itself? That would also cover pie_dump_stats() in
> sch_pie.c, which appears to use the same shift.

Confirmed - pie_dump_stats() does this exact unclamped shift today, so
fixing only fq_pie's new path would diverge from pie's established,
shipped behavior for the same computation. We'd rather propose the
clamp against sch_pie.c directly and mirror it into fq_pie once that
lands, rather than fork the two apart in this series.

The rest of the comments will be addressed in v12.

Thanks,
Hemendra
