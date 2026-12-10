Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908738;
	b=l7Qzn94r7+g/XoMvelpF7jwh1u3AfqyXgnxAgstEh4/XCfoCD/kygedtVioYZDJKg+eL
	 tK60Yw52Ak4P5yUreXHsHxhIybfc20gLPS/GSgVuYjcSJ4fR3jthsukcgd1PYmLHegT8h
	 YkFfGkRhGA91gGeu03Orrdi35ml4p6TGWbs7iwkyGdI6A0Z9QizjrhfwQhdVfDzFIc/Sz
	 Y6UD/Qy/5GxC28/iwekQ+n594kW2LkVuY0gIDziXgQ/Fd+zwkmnJ+RD1+zvRCZ387Gu++
	 uYMRCGKtarWV9ohOhDv4lMl3ce2N29iPQ0B0ASonQBD6LxLYWfmpoIJrmhHBIthjHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
	b=XEcCvoBifKOXD6JJiUbdj92UCIKsEkcj0BrdXMgNtb0kuzkDbL37WT2UEjDzuMJWin5I
	 x9iT8pVOL+w/e8bh0gaipO4Tz//U7kVhD9sjshie7DHvYwXoISBNu5azPFB9rJ4pZ9aw0
	 OSqEJ8qscQyRMJkkgmDCPTXVgWhu/jsazCK1px/1vfuqYbIm53iIa97OftRYAOaUMBtYy
	 Es+qBk0h9vv8PatEPueVzvggXqel7nAbAMWJ4C8N0qCQUb71OLMv/TkoxAiGHFzBkx8gn
	 3EbMEMMlp90CFQQchVVCUrkGffTxfuR83gLfLmcasHKqLQX3OMbNSxQ6IRYS2AOXQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIgJoytN;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8949606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8949606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIgJoytN
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ad099391dso904897eaf.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908737; x=1797513537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
        b=rIgJoytNP2+qt7TMhyxnXmv/SaE7OLaD7h3JtLyuRp0jzrSLBhTMT8cclQJRhlmHGK
         yNT/YH8eXGwwafxb5iWXXzKJTPqciQlqRqw5DdgnBrgVjbF5ehDzO5OIHKdT7jybMoOd
         NIBXxFcIU/CKmKPckqrqpRBUbjind+4W9DFqYMwLxKcECYGTicjzj4sc3YIn1taKHnJs
         v/rm6DXCaWBXkuPax5B4JJp6UOUYFcsB4b1EFVijixe5XHItC2IOhz8i9KFJt8ePVBFW
         pwKlgh1z7n9C03uvIUU7muwPy8Lvg9i/I3b6e924gANmEHn1kYuVQP2li7dz/Hrt75vN
         Or6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908737; x=1797513537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXDuQv0NvPQISD03LpEZCd3CCSV00Ab9GPZNEWoz79U=;
        b=h52u98EJeHih4KP25WabLf6T4L1A6kf8a6SlDKOWY55huJzJkr5lgeq9jjEV2VuTHC
         DC0srfk0CYYGCyk3ePw+p8EZF6IDtUtn/4hQcklyYIcLhGYdOFZZ79DkjF8wq1wack/D
         7wwKhcVWyXUw3hmErMGvyE5oOT0lylarqnVE2xjq+90gBsCypVSOo6JNWY8b44WTbcHK
         YajAfeyPHUHIKCMwSERIp446ahyQe8XOZhh6ehTVth4dqvS+bzo9E21ekbQpMQJIAGRq
         FDeq9CtF4Qzx5OJiRbnlH8BncRbIK4f4yjWNFUbQu420qNLnFwods6h9ChJtkoh+28G2
         WUog==
X-Forwarded-Encrypted: i=1; AL+hErFQUTNum1jxy9jZlOUxKCxuJOMwLFdn8cIrF0AY7nRfjturF0HBzto4+jli+BIGaBMJqVmTJb27fJ+z4g9JXJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2IwreHwSOtdyKlXqBA32aiWXP2T/bUrKZG0cRNvi4ry0rKcV4
	nPl2RpaY6wmOVubwErclOVG6hpJCrCu1GtK5AZRv44gvx42XoOJD092n2R50GWMt
X-Gm-Gg: AZFdTZf7ZulkUybsOo/ALKvwyJrJCQrO7ILMRWmnV8u0qXQR0xVGD6wCMmtCP2o3lXN
	Ul5Nb+85LT3u5R6zr91g3Se82m8RD2KELa+OMWNKofZaG0onGDhtJ1xW5HboyEdKsVFtXtHJ3Sg
	svYV6d0VORCLgYzzt3QFnPfK/hEt5X1fziEsS6kAlkTm+83ZWnWhuyUXXJ74oSRU4MR3zBbwNl5
	MgchkZAkvfcnXjxaBHVMyvKXZLkCDPlz+sMIcTTrbXl2w7ea2UAOWR+TAKAxjzb8YRDk1k1A21Y
	KZwFGFGhO8tZFJIBNlRAT26YeGrdj8tGh0mhmZTHPfXi1Hn2E+oo3108NdOHzJCD1ZSeNROGf03
	PWRDdg54R2H45TnVX+gRO4gkx1VbY4uPDsPgJagHpCOAzuImKxyFzNnhLZ0ZVzA8J/mY/PNThrQ
	+rSHBHtHD5bE6Kxy91h6j6MKTNePGMa500J+/gOTzxuzzMs/K6auxHLxFeUFzjjLcV23PZ/Xi+C
	UMXt2QeELHkHjAqy6GCgRA24RvfPkiGLRUotdDXnlFganlXyV9hynnsZ5gbhiS1opSXEvqrtOy2
	xFVbEMmwkBR/7ldAktM/8qHWbIeO8SNvxkWht4L0koDQ9wzjhO89+m5G/3Il
X-Received: by 2002:a05:6820:2219:b0:71a:f5b7:e0c6 with SMTP id 006d021491bc7-71c29c20861mr4970601eaf.51.1796908736695;
        Thu, 10 Dec 2026 05:18:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:66::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936e8fsm5245827a34.5.2026.12.10.05.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:18:56 -0800 (PST)
Date: Thu, 10 Dec 2026 05:18:55 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Krush Chavan <krushchavan@outlook.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm/selftests: add a test for mempolicy
Message-ID: <20261210131821.3155944-13-joshua.hahnjy@gmail.com>
References: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
 <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d9d380d2-459c-42e9-b0fe-7183f9674a3c@kernel.org>

On Thu, Dec 10, 2026 at 02:11:30PM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 14:00, Joshua Hahn wrote:
> > Krush Chavan recently reported that the mm selftests barely cover
> > mm/mempolicy.c. 
> 
> Yes, I like that.

: -)

> I'll wait for detailed review (and will review myself), but this is stuff for 7.6.

Great, thanks! Sorry, I'll be more clear that things are intended for
7.6. Have a great day David!!
Joshua
