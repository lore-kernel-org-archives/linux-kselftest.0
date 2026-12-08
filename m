Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758031;
	b=pfObGqj4ZZzQ8XT99GLJVLUQyLLTVXdBBgeg+zKR85wI5bpLaRD7PuTR+2gdT7gtX4Ez
	 ocdOfUglZVgz6ozyTqwPXadF5jBxWv0G1YEpI64rSahwNN6k6jKLgb7P2K4auXFqGTgVL
	 yYJKyhgv9jlAeavD131sZ4chSCHb9Ti4wOdcr85fwYVx3K6jIGygJCYvaWWoovX+ywpVD
	 jeyYi0d5Pw1AqU6bNX5OAKF71lsSffQwz/NpSrdbHc3S5Eju+8tN7pLyoZa00CtvYppYa
	 HuAmS4rQGw6dqp2UeXm7vyvcQLr8/P+VMJ68EGAAkzXeavO1iLAVbIWVXcp49/SCb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
	b=xzInB/Ui8mVZ/rbBf3xNERIUrHmqR+g3zacjRnc1o6uj3EgSoxsD4c2ZQsvtoVSg89Dt
	 xdnmOl6D1M63M2OZljIszpZ7F5m1yOx87gajUWT76Pj3QgPtPuqInPUpOe9OxqNy9jU9L
	 5iuEmKYD49oyFSHx6cmp8cdrrgQngD6BSh7CYsOJdvl407TJheeR1x9NaSpSevaKq1ALv
	 8p9P7IEvV5XPPrn/x3OP5fXN9kntt0tL9fmUGz6+o/MKgDQ+y6HXise82hkCfhckEmd6c
	 mzrnCjktd+b7V9APQJzkMnUQMdVYmW6N2hLwawC5OkHS6t6LCWgBA6E3Ee81WTQch/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SO75TO0T;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E228606A330
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 19:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E228606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SO75TO0T
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949680e6d83so20429785a.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 11:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796758029; x=1797362829; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=SO75TO0TmnPdUfP6mWZIhz/3RnTaxKMiVT0u8NV1TXDb41IngRK4G7gY5/avMuhGGK
         FrX+ZF5BoDLpDqX0sME4nUJBTLrv4Zp9fZcV5lcxnU1hhxH4SPWRJqKHGvE3kBOkjak3
         E5QJJRGVN1Dg/qHfsZ58PivpF1JKnm/f4yw+Fpmfwmsi5X2lQeAmGGv+Cj96fSZ/zY/H
         sbBdgAYYisHf39KsOLRozFRascKoMIZnZkPBcCNqPJEOKTjcHKQpPXC85oIK7rpD1qMT
         pHUkpYejzpSmrCw8Nmvxc0evj/2aj3l2+upLAF2YU2xbANA/cN0LrcqjtmUYoVK5e5YI
         uoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758029; x=1797362829;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgsqaqhRBtmpxvPyxQr+T3A5ZcJQ2T9SuSkb7ari6oY=;
        b=FzGIX4E4zoQbErjPaUhLrQSfjElcK7hkkLMUwDYqBI9FOjLFzOAgsUs+B/XE2TP4Fp
         EJTU3/R+RIJtKfIk5HmxiPH139hWl1S4Zqk6Ur91YlQ19mC3pD+fBbrzLa54vbGvtp2u
         Dnh8mepNkOeojTCzWOF3BrQ+tNhz5dFTR3cyhpnYgZIJ46L5keGyfTmP+biwjXH2qIQF
         xQJEKCPpM4k6VvZy1cgreZfyGM3geEF6OqMHVlb8IK0Sofgy0jE6LXEbtYwNI+8dWjU5
         /C99Bew3PV27jlAOMTPHT0lhL22QwA+sXpBCa5qXU3XkfeIRWnUIcoZrv0FLVm+GVRc3
         jwsg==
X-Forwarded-Encrypted: i=1; AL+hErHIkULOk1EF4Ncrpuvaq0/RNrof2SbGlYIIoBbvLsYHmvY6kJ6YVYUfJdwfFRRui+Pf4yGG9YKm4KHAseVdKKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8JL+LGA1xj5peyub/m6BloM7/HqsUqguIu4mb4Lo+JyWpY4uL
	+Gz91h7byc9EtouJ/mlPj66wSQF52DIUmwclYeIY1ExtNgqZQvtVBz3UTeMBmNq2SO0=
X-Gm-Gg: AZFdTZe6aUea8AelsPfPOdQzSrTeMDg+GH6f+O6SflV/JdTQH/ibNaD0l69voy079sM
	ROTIkhjKzTg6MXqy1eyS1Mq5quchmL3CbmRTgXOd1lSnO9kw7me+TCy5FSDb1Iquox2xkNP6UUt
	409DViR1TQYI7w1+GNC8+a3snU2nB5QGSFizVyqcDUIwqFqtIBjN9U+JajSBoiIV8AAkB2Tt5nX
	ups1hr0sMwJYU3stmHDF9yTFTY5SLH+SLkw7b5ZeyHo+y1TdPl9SLFmRnCUo3MlwFpm83TPvgdx
	JBg6/exTRI6x5n/an+MB/OHUjpGCXxOCCHn+AdWnrFOpUWMNggGpoAC4w2D9i17X1eiZzkYM1vh
	djBVHpsniqBSc9+Wo7X0zD1cs7ICJzBDTxixm/Zejaj+1gBpXk1q9Qa/OKMMc7VaruavS+ZCQS+
	NF3K1VKlHuOmLzk+Er2aPTG0HOPFb8bPDCBGnjJ/L2itJhkY8Wuz8mFBv9SoXL/unac5+Y4bHz6
	mLSXWEfnJIkgzJ6QppzJXQQA6e0yAAZnmlYBurQ1C9OrctMR9tMnsRCYONbcGJGXKZdjBTdesNS
	Y5/VdTEhd3KlPQuiegj0PwZwt4VVs7NekJ8xLZ6bkntkHwmSICIOObJf1ZoYSH6UFmo736lFZSW
	9UqzA8ck=
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr94230185a.46.1796758029197;
        Tue, 08 Dec 2026 11:27:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f82c7sm236885a.11.2026.12.08.11.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:27:08 -0800 (PST)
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
Subject: Re: [PATCH 18/60] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: gourry@gourry.net, Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>, 
 Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <awMbTMt2M876rTy9@yury>
References: <20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net>
 <20261120-private_nodes_v6-v1-18-74f5f9a115c2@gourry.net>
 <awMbTMt2M876rTy9@yury>
Date: Tue, 08 Dec 2026 14:27:03 -0500
Message-Id: <179675802355.2841792.17344328811543103384.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-22 11:41 -0500, Yury Norov wrote:
> On Fri, Nov 20, 2026 at 01:09:09PM -0500, Gregory Price via B4 Relay wrote:
> > From: "Gregory Price (Meta)" <gourry@gourry.net>
> > 
> > set_recommended_min_free_kbytes() reserves two pageblocks per populated
> > zone to help THP allocations avoid fragmentation. The reserve serves
> > ordinary allocations, which use only common memory, so count only the
> > zones on N_MEMORY_COMMON nodes.
> > 
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> > ---
> >  mm/khugepaged.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> > index 2dc4245814df..a930d99f89da 100644
> > --- a/mm/khugepaged.c
> > +++ b/mm/khugepaged.c
> > @@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
> >  	}
> >  
> >  	for_each_populated_zone(zone) {
> > +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> > +			continue;
> 
> This is the 2nd time you add this check. Maybe fold it into the
> for_each()? Assuming, you keep N_MEMORY meaning unchanged, that would
> look like:
> 
>  #define for_each_populated_zone_state(zone, state)            \
>          for (zone = (first_online_pgdat())->node_zones;       \
>               zone;                                            \
>               zone = next_zone(zone))                          \
>                  if (!populated_zone(zone) ||                  \
>                      !node_state(zone_to_nid(zone), state))    \
>                          ; /* do nothing */                    \
>                  else 
>  
>  #define for_each_populated_n_memory_zone(zone)                \
>             for_each_populated_zone_state(zone, N_MEMORY)
> 
> 

After taking another look, we only seem to use this check 2 or 3 times,
it may not be worth the additional generalization.

I think i'm going to leave it for now, and if we decide the pattern is
likely to repeat, we can add this cleanup on top - for now it's not
much of a reduction.  Once things settle the patterns should be much
clearer.

-- 
~Gregory

