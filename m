Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.100.38.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412778;
	b=TveU+98e59Hk1+gHZ9Lg+I/uMcY/VMz1cSn+OFmGpjUpViKEX0Gzl9idB5+BpmBrj0o9
	 PUlk16DMBrySS+3eBAF3X5uJZoP+lXn9eNopQKKaK1QMZFPQMdGnoNgge2OOZvPKpK3af
	 SMWqYIUkVQ6AfPC/2t9o3mnktM4XyQw0I336oz5fLTiOTKjpry9LrvelyOVCX7JWQvFoG
	 R2R91MLRC+vaSoU6VxN3cUeCnoXsuSXihSi/mlW6ACJM0WNub8L/x9Wwshna6Os7T3PEm
	 YNiHjnQigk8xCvdPQXJxbSrSrPB5StVxajWFezn+MRVkgxi/BBheOVjFKcQVIJWgi0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Rspamd-UID:X-Rspamd-UID;
	bh=0DN4H2/eudhGZ1eDP1mPpDQVSjqNERQXF5DFzlCkrcE=;
	b=uiy4aO3oX/eAj4s7jZKEaDfwmm4Fgy915hk6/quDRGXyM2vgV+/3HRTYDp/9HkWOwdG8
	 9bOEuKZZoxHAvGJ2fbSdTH1N1OHL//w+JODvbXBbwpAzNKJl8uhQU603cA74RKa/kv19D
	 KgJV7exEccWdjUxkMbASShSxtDC7wXU0wWvqVSi7m9zqfpwmyreq6iFrSSuIPuvuqnivk
	 vY3xrfhN5ULkHjLNTFy5QMKfIFJoOqrXFyrFbftIUVgrRT27t6raPvVkN5SxabVMg8/Eg
	 /mrL3rEZ40ge9Qp1Rmd7lt1qr4bOm9Tmd0I9LlY4JptiyVfDzkTj0BmVNO5yFlGMzbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uni-hamburg.de;
	spf=pass smtp.mailfrom=uni-hamburg.de;
	dkim=pass header.d=uni-hamburg.de header.i=@uni-hamburg.de header.a=rsa-sha256 header.s=rrzs003 header.b=hNGh5alf;
	arc=none smtp.remote-ip=134.100.38.114
Received: from mailout.rrz.uni-hamburg.de (mxchg04.rrz.uni-hamburg.de [134.100.38.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A5D606A320;
	Wed, 16 Dec 2026 09:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A5D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uni-hamburg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uni-hamburg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uni-hamburg.de header.i=@uni-hamburg.de header.a=rsa-sha256 header.s=rrzs003 header.b=hNGh5alf
Received: from mailout.rrz.uni-hamburg.de (mxchg04.rrz.uni-hamburg.de [134.100.38.114])
	by mxchg04.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jq7f70vtDzLlgm;
	Wed, 16 Dec 2026 10:19:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-hamburg.de;
	s=rrzs003; t=1797412767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0DN4H2/eudhGZ1eDP1mPpDQVSjqNERQXF5DFzlCkrcE=;
	b=hNGh5alfktyNMfRBVtJoIBXcgbpvfxGVEYbqzwDXLBJkigR8AeNgpbDt5cW0tQRRGEiQBH
	e2FvD12DIoOzq1tTtmCCQJ1lue6z1i0fM9VkB5lTq3J50p3Hzw9aPDa2yleKsoXBLx8y+Q
	JkKQHLdOHVDJQyPnyWQvu9ypjHWdUs2RKTsd0jup2Zk7t8GdNexGE/B25DhGK9dK/wEZ+k
	EdtoIm28jof+CHpwx1VNoeVW6Q6rtA2uT/brO5L318a7kvlijsjyPlh8fT5ojpEvgn6pzj
	mozaxt6sZ21dCbvgp0LFIUdxQZ5iD7C0p+YV97gWILQ/4d+NofEa4A4ESbrESQ==
Received: from exchange.uni-hamburg.de (EX-S-MR06.uni-hamburg.de [134.100.84.89])
	by mxchg04.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jq7f64z24zLlXt;
	Wed, 16 Dec 2026 10:19:26 +0100 (CET)
Received: from plasteblaster (134.100.32.91) by EX-S-MR06.uni-hamburg.de
 (134.100.84.89) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 10:19:25 +0100
Date: Wed, 16 Dec 2026 10:19:24 +0100
From: "Dr. Thomas Orgis" <thomas.orgis@uni-hamburg.de>
To: Balbir Singh <balbirs@nvidia.com>
CC: Bradley Morgan <bradley.morgan@linux.dev>, Andrew Morton
	<akpm@linux-foundation.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>, Balbir Singh
	<bsingharora@gmail.com>, Oleg Nesterov <oleg@redhat.com>, Yiyang Chen
	<cyyzero16@gmail.com>, Shuah Khan <shuah@kernel.org>
Subject: Re: [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter,
 version 18
Message-ID: <20261216101924.24baf1b0@plasteblaster>
In-Reply-To: <d23840ab-2eae-44fa-bcad-d4a27032c719@nvidia.com>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
	<20261215112109.2101048-2-bradley.morgan@linux.dev>
	<d23840ab-2eae-44fa-bcad-d4a27032c719@nvidia.com>
Organization: =?UTF-8?B?VW5pdmVyc2l0w6R0?= Hamburg
X-Mailer: Claws Mail 4.0.0 (GTK+ 3.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: EX-S-MR08.uni-hamburg.de (134.100.84.91) To
 EX-S-MR06.uni-hamburg.de (134.100.84.89)
X-Rspamd-UID: b4b044
X-Rspamd-UID: 3092bf

Am Wed, 16 Dec 2026 14:09:41 +1100
schrieb Balbir Singh <balbirs@nvidia.com>:

>=20
> Also, what is the use case for total tasks ever?

=46rom my perspective, I want to be able to tell if a program utilizes
our HPC CPU cores with many threads or with many processes, if a
compute job starts lots of short-lived processes or few longer-lived
processes that spawn many tasks. This has implications on job
efficiency and also can help during troubleshooting, for example to
know which parallelization mechanism (OpenMPI or multithreading) was in
use.

By summing detailed task stats, I could be able to dig deeper and
compute mean/minimal multithreading, thread lifetime, to tell apart
openmp-style worker (pool) threads that live over the whole time of the
process from (less efficient, usually) ad-hoc short-lived threads. But
right now, just the total count of parallelism is good enough. The
accumulated CPU time and thread count already tell a story.


Alrighty then,

Thomas

--=20
Dr. Thomas Orgis
HPC @ Universit=C3=A4t Hamburg
