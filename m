Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382112;
	b=gVz55yRDSB68IcrkJPs7K8lKkon5nfoYrtXcKETcucwI4LNzreTRmw5QVyM9489x41kb
	 4GvaoA5S22xm+WIhkG6AJpZXqPTuMIPWknhPDT9RB8bMArpV6lBE1w9OtCKxFRj1v0R50
	 CLFZvhopn74TZQ85r+aT5qelr/Gbg1Ax6r/yeKrY0BLYcaivYVDSwZ0rW5PVMKLP/l3om
	 L1PPKciPS1WlMzKqumteHatcRixjEpbpdctC24qiJMlRfr6T3ILOdLOUpuBU7uP+oz7Cp
	 uCN8Dj1da1vjmzOgBpQz6+FtWcc55rCoITA/4nPMEAR6axo0bomZkw+dhvZlN0CyGvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382112;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/AkEuaod7v27ceZ66oRjIvcp8Ole+voVOmX4RScRAkg=;
	b=UG0YrAXCp64nMp7+2PPIFwp8/OimaeL/QqqnKQdiZfi2jbKyOj2lZZtvi5G9TOcGHuTg
	 G2CCU7F7K0gBCCTO0CuEFT3xgSXxb5iOKPQZCR6xw9YrYa0ZS4XWUBbdHm3rbO92KAaWd
	 dBEr5DFY/UueVKlUOqm5qtggj+suRVNjMqjH9qXFnYat0NAN5EHi0Iwwst2mhje2b6Mkz
	 /oFzekpUG8O3EYZbVTKK/+2sjvpGXYSIrdy0zR0Dr9TkVXizMq3Pw0T6e2sMOW/0DtaF4
	 hOXMiBc4cNyPNUBFHFL+jmb0bL8Q3XlWVsX9ya/SwWqPcpHRQSeFlSAXXGycqoHPUpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l;
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6572E606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6572E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pS94UK7l
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eFaAJxdnOuawUZU/4FPGPIzZGmwnrtSEt0yXC5Dcoxg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797382109; v=1; x=1797986909;
 b=pS94UK7lWjCQxSOrsehkUJOuCC8EOl2yuTxWZsVtHGXs+ngKkJVry3KDzsCKFWiLz5HhHKO1
 VIk6pGSW1wKuB3dRoQFxvmhaHnI8N8cyaCxc4FJkmi38D+A1SvxSVJE3BsZDrauhqVrgmeWwuF9
 pU0iATE+przuBZiyPhU/Ka4g=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c42f919977843a7;
	Wed, 16 Dec 2026 00:48:29 +0000
X-Mizu-Trace-ID: 1c42f919977843a7
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 16:48:27 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Jin Huang <studyjinhuang@gmail.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@kernel.org>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Message-ID: <ayHfx2Yo7w5vEyBS@linux.dev>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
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
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>

On Wed, Dec 09, 2026 at 06:01:25PM -0700, Jin Huang wrote:
> test_memcg_sock() creates a pipe for each tcp_server child it starts,
> through which the child reports whether it could set up its listening
> socket. Two error paths jump to cleanup without closing that pipe:
> 
> - if cg_run_nowait() fails, both ends of the pipe are leaked;
> - if the report cannot be read, e.g. because the child exited or was
>   killed before writing it, the read end is leaked.
> 
> The leaked fds stay open until test_memcontrol exits.
> 
> Close the remaining pipe ends on both error paths.
> 
> Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
