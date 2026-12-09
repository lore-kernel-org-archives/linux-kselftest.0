Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845606;
	b=af7wvbYkAaBVZNfJ/y6bRjzgdyVWerjfBNHaWi9aCWnFZxwaIuKh0UZ4pZnBGMLdxwOy
	 Te97RUHIncyQF+0EDkMyLlyiT4cL7jhSfPiCNVcuhK+68r/VKt7nzTzdQu/BKmUD1J3G1
	 AIYZ/vxndTTLXpeNONl1SklrYxLSd0ItjOSirs8tmiYP2JyEHKzum7VSgp3MZYRJDFRbE
	 0s1YoCjUrUiQYhVqEqNyO4iqm5yF+Sb2uqo8PiWIzk9Rf6qfCH/BCrDPPbCBaVN5Xwf8g
	 Klsf5jTTVA9Lt9+HyxuNgLLUIT1z/L2qF2sWZdd9ZCFhRcoNKjlTQuich/95MUycOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845606;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cKR5imV69Cg1klhj91lWQgaUByV3nmYNS6/Qu7mMlNY=;
	b=gMJ4FZ11aohRoWEny8s47Dh8vot9hDqHwBxYBfXqdCXEdTfEsLbwBTXFVSPJE/mN37/n
	 kSKer5eGoYvj3V1NLCAM1edrVdsbhXcDAB3Ysk6XiPpFilAm/VXoPL7vzJ5yTz/InxRMN
	 +Q1T1p9abK/LNekVSu5KMxHckQq1qIwezlAO0i8mLFdEhWp0Y7JRZDaEHve6xK1BGccMs
	 wDq7EBBoSGcAg32S3gywRj+FFNbrKUDQDAi1jNNtpl/8j5qMvKkyOhDbCoarnnKVkgCeL
	 7bsi1Kx1V6eEPRwiQoL700JcE+f0L2dLkIXhfcycMEtUXv16+MHc775IwXt2QLClDyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FZkmZgAe;
	arc=none smtp.remote-ip=91.218.175.98
Received: from mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2294606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 19:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2294606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FZkmZgAe
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5VtXS6I5Pnd/eAxPXa3snsEX+EUcTzK7HZP9twJP36g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796845603; v=1; x=1797450403;
 b=FZkmZgAeW9AOvBFy0KZoxXzauyzduBiknsGNE0Zfv6ZvzGWzTgEU+kbxKrbPCcaRoSNH7yUb
 3GWdEjw1nV2AqBIZ6OcaMdf3mU6FarsgUNjgIWoYlVFWAJxJGzhODDtJUReyfXQMbog0o11swLS
 QyTi+GTUD2Rzua99BZ66SIPo=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1de6d014ffe7a236;
	Wed, 09 Dec 2026 19:46:43 +0000
X-Mizu-Trace-ID: 1de6d014ffe7a236
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 11:46:42 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
Message-ID: <axmwDW83KU1bYhbz@linux.dev>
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
> 
> With the rest of this series kmem pages no longer use up the charge that
> the charge stock holds for a cgroup, so even more of it is still there
> when the cgroup is removed. Then it failed quite regularly.
> 
> To fix this let's look again for up to 3 seconds before failing.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
