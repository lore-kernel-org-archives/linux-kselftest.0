Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783119;
	b=ez+0mBTU6ZLGmrijX+nmAeddxbVhR+Nm3EUq4tjP8g3hCcgKNdes0SZQ3PbMUenbd0hV
	 ezs+M0H1EqtB6hALN1vCwe4Ng6MwOqB3QIajBcclDysyffr77aSdWWOcjunE82W1heLhE
	 L0nb/cv5wz/wcA6r6/CrYIkSc1moyjep7AKTneQxgLEPKBPEMjkL/WUmkC2CYmbIDsN6I
	 kBlplsNXy3GemYeXWYFqsldlhkH5DqnnjvG0glNDpXJ3G/dsMHR4k1uKLEE/fDTwxGviU
	 ShPxK3fEVtF5dMo+slVvS/et24WKLzL/oOJL8Be+tTRAn3sjzz0q+ayIdn8U5CvLrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783119;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=9O+QeWvr8x3E4uKYNVkRLuKp35yvITAWldzcFnxa/a8=;
	b=D4dO67h3dE8GQew0rYyrVT8EeTjLty1gcnERUMCWHnB5Rfwh6ahXWY8eYl74M46++GEz
	 9ccdkLMEa7OY3otp4woAHQF9llLzZXGcfkQQVpcS/ovIuDHCtMCGEUSPF1zkfv91MSW0l
	 szJnKCcx2JrVSbzLk1obfaGlJTyPEJsSgSecFZ2zsY1OK73r6DJYXw6lfRenzPXRC8B6E
	 0ZmS4il8kf2uixbdFMB2sWZNQodj8im8fjTK/4+nsqRIOzLPcPVvKbpz07eY2PU5dgWvs
	 0RiCmFfdQUxhMoBPGGSnNc3Bz5Q8bzVtr2dBk9AaynkkE+V1PJh6fix7QmtaMZI9I4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvrCcYFk;
	arc=none smtp.remote-ip=91.218.175.234
Received: from mta0.migadu.com (out-234.mta0.migadu.com [91.218.175.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36706606A320
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 02:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36706606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UvrCcYFk
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sTBSu4ezkJtjMyaDcQeLo7rQRd0QA3WSWiZg/jqkPNE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783117; v=1; x=1797387917;
 b=UvrCcYFkVqR3SavJ0/FXTx+iE3JuEg6HIDAwINW6TL58moHPWlMMryKYaRoyoEQsPKOM9FcO
 NCpRBIiuStb3KhzkpRJVSeyYYeNpj4xA2KtWOsR2t+85d0ST47NIN/kbfvIWtZGclDpBpPj0lOl
 4wbERJjMnRIafKmPw1KGOEnE=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 249bbf468ab6977d;
	Wed, 09 Dec 2026 02:25:13 +0000
X-Mizu-Trace-ID: 249bbf468ab6977d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
Date: Wed, 9 Dec 2026 10:24:46 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <5E222167-E363-4846-9AB2-A5AE08A98987@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 09:10, Chris Down <chris@chrisdown.name> wrote:
> 
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.
> 
> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>   memcg1_oom_recover() when they are uncharged. But that said, no other
>   kmem or slab uncharge does that anyway, so...
> 2. The root's counters are also no longer uncharged for a page whose
>   objcg was reparented to the root, which is how every other kmem
>   uncharge behaved previously anyway.
> 
> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                              before  after  root cgroup
>    64K pipe, 1 task            8800   9526        11011
>    1M pipe, 1 task             7052   7758         8527
>    64K pipe, 4 tasks           5999   9597
>    1M pipe, 4 tasks            4822   7426
> 
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

