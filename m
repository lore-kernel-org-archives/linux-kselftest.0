Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813923;
	b=bm1lqRptURO+WRpKTN7EbMJVECj3vea1XwbJMdiGjvMwXR1OslVlnvLEDW4yKzNvk+6I
	 3g5ETsX8avbYrlN1BoRMBFYG9Nb7cX8ByM+K25LqpeRgElXe0bakNtHYEDEjAG3eCI0Xf
	 Oi75a7Lkpc6F953Lqat5CUdRQyCoyEsemCrkT1L4GHfcqbCMZzUq0KEt1EeAb5kwnOBu9
	 iduBHEbYkszrOk9uX3rgpc+DjyDW0gBNUK/dlUNSTP+kjiI0lVb2h3UFTeTJHbbJ5g8Li
	 AsxK9g7/z4CpKcPQ/aFhYBGCd8p++7+fYcOAtylsBtUGtQdruEKoKTU0/zaNk5gn5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
	b=JQsJMxkB9+6lcib8vUZt4uLZAVkiriTlBI2MtalLNCAt97frIYAfabZrII6KfrNSn5oN
	 PfceDON/PMl/uEPHjYJPptJvBeZVeJnLpLU+/RARkKu8xLhms6hignmVAMRLx/XgE8Eh4
	 UwsfSP+dc59HaCCwfGENYJeALJSynapI4D2ROEmDYxZCb+a4wEi58YcXabXNbLg6Ponv/
	 yPqe2g2TJuhuACm09Rxd1MLHgC5+zP+QR8I9r6VltdztHD3H4c3+ecoQw8G3oXhUWyhuS
	 SFmW3BfPUC9MldK2iCwTraTlSrHyt2IviQ4TXCDherTOG21nbU9PsurUuwMUBvMqSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK369jLV;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C958606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 10:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C958606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DK369jLV
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71b945cc4a6so481050eaf.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 02:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813922; x=1797418722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=DK369jLVJNDYOscbi/nqFDohBaZklF6CJqfYFl44WUPlem4SeySzJM1e+SUX63r6Ic
         opLZWu0JAiC9OVpyJ8HgwIWiTO5EIMgxFbPxJMScAkVpeEj6Dg9iAbsEfowIZI0OnuUy
         iCY2TU8D6oDUB2P0cAija92i9Dd0jiC9WGQEkhmre1TjaRls2Z6r241Y0WPOdeI65awL
         rVCXuLjWBN4/GCr6m3UhgAFp3SH1CkKFahlLZiruI7WivauOLkvGsCEFerMkS2KcSc+d
         LzuDjEKPtc97oaxu0NWAtip6phY9ddVdNOs1WQzKpsPpwhzpoJYzScUfqAhse7/ifxmw
         29Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813922; x=1797418722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wxu1S5CmW3pUG5xgIrE8i1Yr1OmrYZ/oAxWlMdu1mI0=;
        b=bFoF6Z5QVmxcSN1rTyYDFVTV6QP0m6l8WCBYyJsR+7bDWVA6TOPeZs/ebKBIyQHX7o
         b2hbz/rx/uBiffagr8f7UhC/PyFuZt5BdMgvgwo7U7goZwudnxurh134KKH33O39SNEI
         N8FvC9a5Bf1DCC6X48r/rjdjFyn3zDBy4bE7w4jJtT1MYa1QrHnIL/O0aPliwYH+xo+C
         AvB+cNlCb2kOBj7O+sh1yfG2T12a0sCIbZogYVkBGb0xzHmIMOAu2kN1NOeoGF8agHt8
         WXtSIymxganFCxaEPpQbrL2XPEGWdHeD6uDJbl/aH77/0GHdfcdQCGqckZX0GEWUPnqp
         kZYQ==
X-Forwarded-Encrypted: i=1; AL+hErElZJzHfolFo0Rg8YAPoSPI7NxsVoNDg7bl8zrXPyL0oNyzUmb1o8+pe91p1WUebW/Fbz5GA5ECkym7pgumzsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aeeycbsO5u9/BeEvC6COK5FxPyP2tEl5N7XyYI6d9wU9hIKti
	VkRvLCbYbpUTM1osb4Xn17LpwzSyntdkoFjm+jbMvB99vEIRdFPprJyj
X-Gm-Gg: AZFdTZc67MHSF8sMCxH8jfYrc5mMVSD2gGNkSVMY+FndsaxEWn5WtByewqkLODZFUoN
	kS8LxpZgl2M9dnIYdKVAQAEnOOQEmZxoNZaxPKZiEBAwh19gRvggFoiFUts4iz+2bU8IxRe8U/u
	keyPyeH5tz9rmq0y8IIC8FLjviPn6a+MXeLtMEt3ME13dvpHjq2aePPOB9EnIKn4wMfR0yfr9yu
	EZ8oiYGM9BWNcscRN+OnXY3t2TjEfK+nntDrQSapVqSt01YJhShe9tP3pqrvYXc+qE1R7Y4+AXS
	PdW8BQK++ALBGqwArsV9zm11TotvrZbQ4YyR2Gi7TtdI3OuEQW0rSvTOJvURThERZKczh++4y2U
	FYcA/tkSeS+gQqEQ1PjmP8K52m5O3/LTJLYBPkGplNW/OAHqqJ/Sb8qq7qS9gEmQpMSHGPb7CSK
	Ws8wJnUoX0O5opbwu+NmcemnozF2IJelSRllBfOyiO5BS37+jdMC2W3h9Reu90QlIVdBX5EEh2b
	x8yHssbhdcAhqRVyHKNzhAt9adhNWCE1ttqt9BccVZfnQQVSXFvNhLZo9sPH9G63elfJW8lBTrB
	pjttf9+EkE/jmVncRltKGflr9UM1Z0fmMD75iXLKLAK15l+9HWoI7o0jUC0=
X-Received: by 2002:a05:6820:83d1:10b0:71a:f35e:584c with SMTP id 006d021491bc7-71c29b8b99bmr1104017eaf.43.1796813922008;
        Wed, 09 Dec 2026 02:58:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:45::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ab4649fsm2062797eaf.2.2026.12.09.02.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:58:41 -0800 (PST)
Date: Wed, 9 Dec 2026 02:58:40 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
Message-ID: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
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
In-Reply-To: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:04PM -0500, Chris Down wrote:
> test_kmem_memcg_deletion removes 100 child cgroups and then expects
> memory.current of their parent to be within 64 pages per CPU of what
> memory.stat adds up to. That allows for the charge that each CPU caches
> for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
> which is when the charge cached for it is given back, and the last
> children go offline after the test has looked. In a guest with 2 CPUs I
> saw this leave more than 128 pages in multiple runs:
> 
>     not ok 2 test_kmem_memcg_deletion
 
It's always difficult to think of a good amount of time to wait in
userspace to monitor for kernel changes.

> With the rest of this series kmem pages no longer use up the charge that
> the charge stock holds for a cgroup, so even more of it is still there
> when the cgroup is removed. Then it failed quite regularly.
> 
> To fix this let's look again for up to 3 seconds before failing.

But 3 seconds sound good enough for me : -)
You probably already did test for this, but I was wondering if you still
saw any failures at all with this fix, but also with the remainder of
the series (I guess they are kind of competing forces?)

And also no Fixes: maybe makes sense since the problem doesn't seem too
frequent until the remainder of the patches in this series. 

LGTM! Thanks for fixing up the selftests too. Have a great day, Chris!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Signed-off-by: Chris Down <chris@chrisdown.name>
