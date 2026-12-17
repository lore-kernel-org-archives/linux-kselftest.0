Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526335;
	b=kEZ9Cj2jQX1l6Y/kMzQO9sSWQryR6o4nF0O82yrdhk9qWxB0isknRVI8yfL7mfM2lJyX
	 /Ec4V/o4QwrECzglYXPQypp4XNfk8H9/P4Yk7PEYCSDptSoNmLzDBTKYpxBxuXK3jMFcc
	 spqnuxHwOqkCUZCmgtKQfFU6vr7YVueP6sl8zEXSj9z2ksN7Bh61RsAYptvoaPIHh7Bz/
	 R/Zuvlak2cYYBS6kdGqs9ARPe/PG5iX9qnvR5JbtqNbj/xD6s+NFuZ59ZqzUZYDgGUFzT
	 j8o6XpfPLdsH6D9YrRNLqpCpESh0ObSjkn4CdVrmqKrJbRRlVuembkQDYh7bFHKPjtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
	b=uJUs2Nl+vTVnSRkdKAGtkYLJB1K2jmrKIAmvAPDmS9Yn4hKxGbXUAuJTJW4feRtVqXHL
	 yrZ4EYskDwAV34hdUJjHmxVjlVal24zozqaMEYeUskVFPv5NTd0p1BUtv6Vsb+DzE/noU
	 1pqOMqXwHNyITVsVFPkDcaqqljgIDPZnkrwbSLIblCuIeFnoz19GRsuSipLi1vFjtxV3y
	 kHl9HTer4UCIiytebJDlATom1sx+9seQOGSMnvA+vGXv4sT3f4vOPngQjhSCQzNlzx8Nr
	 K0tuxorLvbjpKw7x6XntKkDiWCglNGUZL7eDTJV3hELLQSUID20CD/Uu3GOpThodbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WEB0nJf2;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D388606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 16:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D388606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WEB0nJf2
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949dcf80821so102694685a.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 08:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526334; x=1798131134; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=WEB0nJf2qjBWjbxmgMI0JnDp8UT3BzB9tNKFCmCxNkmkw/qEnso1tKmBcLh/9LCQvn
         Gg3Y89pByn5OaJJvRI3ndhanzSIdXhZ29sBikTJzKQwGeM+FWyLLNDLxS0FJEso7+Dz4
         thaFI2VzRheKgkzCVbSkLhj782MBdipksPCJ4DsaigcGQaWe5jBoQGAGElYYjwZCD17U
         AGA5bNR//DsiuIDbu6nydmDFdrJzZ1bo4IflvGr9YuRxurUh2M+RzoHPQcqOxpoGvN0k
         jIp5NhxNK+wHZySYSF2ogyUPVLzgIhjQy3iaQ7C/sv6uCplPWpUaQdBG9OmCdLpi74B8
         wnbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526334; x=1798131134;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTORN+sPK9/maHKL38uJ+kFyMXaHCiRDtaw5bth7BvA=;
        b=PpPWJxxCs9Cv22nR89cQgI5r9GkMcJ1Q8ZcJef1ClLy1Vbx/EDVZCNdQVCkKF734kr
         4OkbssNGG3Tt3F7LWbwyo3ObbNp3NBEQ1NeAEcwM1dgHnUxrBFbaEUjNwyBqSXBXa1an
         padS0PG0S/TrDGnGN7qSkQb3/Fg587vGIbbMA5gMmlnJy+taDd9r4A33U0uNzP3UWJkD
         GnC5244ACyxwzNs4hG0ITJ91C9gV/pe2AvOMmzeK6ZgnrVuG/ejwmQWsgv0qTCNC6Baw
         gfcyu9kBED0jejAt8I/bo2g+6o2+uWiTExaBVR6/TF2pXUQyFydPcuRzAL9azUf4GQp1
         R3lA==
X-Forwarded-Encrypted: i=1; AL+hErEhK/+JtWa58tOK5QtnWS8HEwSOegObLedxBEmgBD3etu5VwFlSqX1dp35iFzrKokcpWACOA/1WtO7cyLshMoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4iYOjpXFoY1zpobZwgcIDfgafH2uZ7eYFqvZuzJO2TOIEPVBa
	h1/aXWNt1l7qXLN4X45EJCgez4DUxglylii2sVy2RrHNG9jUh4kU0KKe/YsPWsENxOI=
X-Gm-Gg: AZFdTZfgcb6PQwqPd9+9RmAYPh/vtRZKPmtTSnmnKt5A3Q0U9c9CSMex8ENpEEmViEP
	Oc/b9Gc5PQkBajHDoky5jJ6N1w7TiIrnaE0aNvC60sF3ls4ZEVFRSOVZo72mC/Rh3CnfSuaYutK
	+hKzHw662rEAxQEVMSF/ixGs58zJtPZ5wh8eZiES3avMFd3TwK9ZPgKRIpbvKozlM5EBz762xFZ
	oaDrKN4kJD5fY7q4WAcRhEdbhjLBry+SGYBwaIaag7ufqmrEUptolxH5yca1lPXKhQpU8Xac3Zc
	RqxonyOeToUSSUM/JmOM448QnEkT3+qN+bdwUawhv2rWNnHobmKn/olkBNMBtoodGTr1v03EH0J
	/jIaZsbGGfMRbZXhBOkWkMEWmc4iOeoPPVkw0OuXriMXx4hLW654nzv+InzYXcgmCmmuJRgMIWC
	hG42EDSUYZsGDj/CgdbjTGw/WQ3x8C6FY3cBmb7PWiY4rHfmZTKpSygmZ6Bj5vTWEgFwaHK6hAv
	pmpYObBO6YIAZye8LCetM0e+7qtrsgL5keQEPt+kzJGBRxlcthiBD94MLYC8hwUE+XYUiQpm/7n
	mSc6ubsikHkBrI1IyJgojSR99tskpOXOivOvVuh1XNOJVz+9wm7lNHHTrZa01FpIBJI6O0gxZYE
	5jSJ02iyXPMVk7JYMIj748jK5qJI=
X-Received: by 2002:a05:620a:ac08:b0:94c:bf77:50d9 with SMTP id af79cd13be357-94f11d04f38mr322248285a.18.1797526334225;
        Thu, 17 Dec 2026 08:52:14 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f269e10sm449920085a.40.2026.12.17.08.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:52:13 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124627.500509-13-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
 <20261217124627.500509-13-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 11:52:13 -0500
Message-Id: <179752633302.2329398.3391106635218851222.b4-reply@b4>
X-Mailer: b4 0.17-dev

> >  static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
> >  			      nodemask_t *nodes)
> >  {
> > -	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
> > +	unsigned long copy;
> >  	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
> >  	bool compat = in_compat_syscall();
> >  
> > +	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
> > +		return -EINVAL;
> > +	copy = ALIGN(maxnode - 1, 64) / 8;
> 
> Nit: Not sure this move was necessary but I guess we can skip some
> unnecessary calculations? (But maybe same for nbytes?)
> 

it's just code cleanliness.  compiler should produce basically the same
code tbh.

-- 
Gregory Price (Meta) <gourry@gourry.net>
