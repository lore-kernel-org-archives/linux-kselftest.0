Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533265;
	b=KKFOnJpsSF6x9gtXH6Bt95HZSp2SVmUbXBLZU0aUxl6iEihJdzbdeEPame3SkfbAu1lR
	 VNCSyuQn3aIskxn/6kOykrJGkjYS47Pd8MlB6TLAosrZgB0PP88bLXj3s9FMxjm5a7UTw
	 Fsp2BOBtqGFKfriGd4cLc6EPWPSMUYiVMjeR86lRliR94n6lf3M2zggZpxY0oDDj7cbjo
	 Qc8Ar9ABet7AitxVySpAU+FAgT1UqgP0qxhh21tUCJ/B7ANz4XX5OxRm8ex5JLEygP3Hf
	 Jt+u6sf4l3J0cK7SHT/NTntAaDxs743trhAdZOekCqHTo9kb1p6ZKadAuQFGDexbziA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
	b=FP2H/tx1uiI8FvFuCwpEWy4IQWjooD1mhx/59p2yjEpELBrknlc4962JdBDAW/Xyeoim
	 1I7abatogJhmpfFP+BqJfBB3zvhQ6BI8cEwyNWi08aD9/l1GbIwrYmJIDXM2oIYY7iG1y
	 G451VrDVBheJBghzAGH5kIBQDWFRxhleklJx5UMNbNJ0m5xs1QNYIi7uaKhfGO0H+ZCNi
	 x/nkSq6ju2/BsSFhJAQJYNrvmnz6o+YZ7ZcUvM2QWy6K8o2L7SPnuWFVYO7qucdK81DRp
	 sOOg40O8MpRM0Jl2QnhIFEQV9ulf+uI7Wdl9PW6JFQ/iTxaYDO61gPe9Ndns6FehWtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2WjFprd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C64606A689
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C64606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2WjFprd
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so602105e0c.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:47:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533264; cv=none;
        d=google.com; s=arc-20260327;
        b=TK6/0h5rc3NC95GAzym5TSMoD2kK+8stivhYpcWBIAkD9DiqDTpejP27ZlbbS+uUxj
         C8mGKk2Bzp/CUpTYm88rUW0uw87/ahA4hskESRGNAsIT01GBd29OC73kcfDHPNxH4LOB
         2QKuAEWMDyP13MZ+o3WcsrRHc/wubNyd83gleD6yigOR8BfS6u1kiCbacOyIZAhSn5P3
         EBnT6CAfHcl4kjxNd8y5ZIyocEgyYTZC5Oa5CBoj/3ymJGWBAAURY6ZhyQw5euOQJtEQ
         zZf696DdHC687fjfxAEtqTglkw+L/nvXsedR9wtjef/iRrQQAzFxD0cLNTWm57758opQ
         u++A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        fh=fS396KP8Fgkcm+xLK1ydlyhwWSOeepLWhuxTHPyF3vY=;
        b=JuiY+cm2B9xKcMo5Y6ncNEb3vImvMO2hqoMhtEYHUIU53YJzVC+9RQSNyC3lXABG6p
         a3bW5zdo/iUhj9PFdn9WFS14mtXWO+BmVJ0s2+Rmh52Qra2+wwYplbmcXuJLEx7NDwcO
         YS5i4hAub0aXx+65JBpzarJQIKctUib7ZihWtbRoMd2jFZr6efvHnKkN7hfbyNwIDDbd
         8Xec2FTsOKtgKP850Kq+XNHMNNpvzRWhbL0qY/d7GkekDvUzSU7+XeCoGvfWiw7xgMN9
         SsXd/El+UsOSC8jij3oLlJkeUbcJy9wgL169Iwa896N51eV33VXj+2j3lh5+PYPzDjKn
         y34w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533264; x=1798138064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        b=k2WjFprdhR52equG1iRTQ3WCDiI1rSnNKiYEUA9vJ5HD3cYq4yad96Nbbtu33FoagQ
         H099Lg8GSW8KNqbQ68IWgvzubmnENuQt3jlwaPDS4H0Prb+c07LtLfbEpoSpRNFf9beE
         h2sv/6Y0cnxyvMavPlePSdbV2w32lYs3bUTbVDTdbPZ0pAMzeUiUG9viNGnjFy/rcPgH
         lrQjzEVbqsaq5ylVs2U3CspUlWlFHlggRQfcKeSStMOef77hyIsLcEA3z84qUu1IBqKJ
         dE111Z/10NwSNzdRbtw2SABG/VtZq7mP0EhKJK1s6/Z9m9eNeUMFYvYpdnHmeTJQkKNv
         btIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533264; x=1798138064;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kYh184frc1uylrWctKAyOGsmGaau+CK4u6S/ATHN9Pg=;
        b=qnQxm4NLcJdw9M46AgmHiOLEUg6KxGDlGSlYFBW0OHIIp/NPzcrtzwMrH2KUguPRf2
         CYMbqD8ahYoKJg11N1Z/Q/kpQ6H6Ct44uxqSxtfJmB6IsMD0tFlOfxGQTwY2vpmcJokv
         OeJwTAr3Uzz2arkZycyc0MStelbjsUK1jVpzzA7jVMMRDD4cQDPvUdJMxJYtgPAtBPX0
         9kAdKD+UrEg6hdhRo5nBPMs/cfpgTwYMZx3JL/ile6dbaRZr9JTrxXIGESKgej3/jRN7
         Xpqu4q2+HqXItbUBxI0Ki7p483KxJZJ3O81a8qwF9iN4J6tDCv1Ok30gMLZZenlRFPYc
         D44Q==
X-Forwarded-Encrypted: i=1; AL+hErHd8El0Bb/jeeCt9g1sRC2lctXLaM62T4NBpOtWBtbBOHYUut/6N9eb8FiDjVKWeAUQo5AYromME5oazOPY7O4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4HKbT1UcsJRQT+A6+v/q5T8+lSVLGz0F4TlJtjkXzZzNU1l36
	8lMLg+73PBbIxFO4P4XKQPGGTO9kS4sK6A1Ky4SeA/F+Xwc8G4K2vyxo+rX3sVdw2vnLZOcL2Eq
	zjyagM8n3D6ym+k3tCSaKQJ/iu6tYRHk=
X-Gm-Gg: AZFdTZcJ6aveiY9QSC9junmhoX2KxqTByCbYdA5iwyQXc1MEDRGc2WrZCaNaABa2/ak
	sBGFa8BQy/pm3nTsQcw0I84MnusK6QFKzxx4jf1uFh1PCdNMuQC3sphfJkcUN9gPfCZb/xH9A2j
	aJKkE4UA7yPQjjjxqmawYu/tneILu8d3qBOQR0jnqMVZPP78akKo8QUglpqUXNdiswIsY+WEhap
	6ZvcDlVXfM0xE/YkkId0SXHgCthA1iuxv9ssB00Nek1lSHF9vN/QdKg69nVkrG4vow0gnDUIFOL
	3b7Zr0qTiHIL7TtPYp72suBGZXkYpyA6mJKruG+j5x28vTUnFvEIVfe3f/ymt5216vwIGbuxoqN
	2+cIM3aHL9EKBNJoXam3tMWJhCLBh8dw9m0PtbNf4kHRKg0rDC79Jf0G/BTIKsW0NjQ+SsVpll+
	ikEVZLMhWFpSEjI83k
X-Received: by 2002:a05:6122:3303:b0:5f0:d45:46c with SMTP id
 71dfb90a1353d-5f1bfcd33camr1645017e0c.15.1797533264183; Thu, 17 Dec 2026
 10:47:44 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net> <20261217124932.500509-14-joshua.hahnjy@gmail.com>
 <179752627825.2329398.1424373411132672183.b4-reply@b4>
In-Reply-To: <179752627825.2329398.1424373411132672183.b4-reply@b4>
From: Joshua Hahn <joshua.hahnjy@gmail.com>
Date: Fri, 18 Dec 2026 03:47:33 +0900
X-Gm-Features: Aa3M54qGgHw57EOKSzmBzlYCi5zQRD67XlXHLIVrQinXTiGQMdWMEnQvSpdXb4c
Message-ID: <CAN+CAwNKUPC3XoWc995veExP9Y1diG+k5xrXvj4zzdvZkdJF7A@mail.gmail.com>
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Arnd Bergmann <arnd@arndb.de>, Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
	Wei Xu <weixugc@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 1:51=E2=80=AFAM Gregory Price (Meta) <gourry@gourry=
.net> wrote:
>
> On 2026-12-17 05:25 -0800, Joshua Hahn wrote:
> > > Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl sto=
re.
> > > The test needs a single mode value, not ordering against another fiel=
d.
> > >
> > > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > > Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147=
052ca
> > > Fixes: 33024536bafd ("memory tiering: hot page selection with hint pa=
ge fault latency")
> > > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> >
> > Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> >
> > Not to be all "this isn't caused by your patch but I found
> > another bug"... but  I did run into the same data race in
> > folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
> > warning as well. Maybe we can fold that into here as well?
> >
>
> I'll see about adding another patch if i can reproduce, unless you
> already have one?

No plans for me ; -) Please feel free to send a new one if you would like t=
o!

> Thanks!
>
> --
> Gregory Price (Meta) <gourry@gourry.net>
