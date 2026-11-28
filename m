Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909180;
	b=FklSORO4SbGl47BGLfvXUMKSY2ivTqGjYob7hrK4MdZxNwWkbdzK3JlQsckdyF3eQzVi
	 OHifXkVi1p5n8uubMvRgDmf7hGviE/ZOAObv5FIIOgFqd/8vH5b1gMM3aHAhmScgDF2tB
	 N/7P+410l5rp9vXBBwvqyLXNUfPHCxrJgiPVIvLyAK7nK4c3LnS+ExgVtJwUak6RFajzI
	 GwRy17QLJ+eQCtcJbT29y/f5VOvaTBjNTzGCc+MsMy4s4y541vVr8udt47bsa87/HDYG+
	 0oRhddWFDfOfy2ePz+0jnDam45bbdB/UUrTN527ShQ2yA40vj45hCA1fsU08ksODQkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LFPoZvXNPoxh0tLDuwkiY1ktu77tv3He5ewnJGJxN6E=;
	b=jvsv559Xdc4I0O6AoXwmJ3tLgN89LwcQfehdG9uWxjeojeWWakDsoiu2okyPHJ8LyAz9
	 m3hKjwGvj1ps7PfEp0mZlEqM2Zo3gok+kzPiDqV9MNtXkJQbQsLUdqAjClTOQiKtsHOQX
	 NR7rp1OZunkwXET/XLGhCqbIk2hwTEqLZKTdldMb7TDq0d0w9NdWvLHtXD8fb5OqccYkN
	 CZ1wXkWpVR8KNcVrzokth20CtWBNVtvVosjDirv4tqwOyQhmbzPVmJTphQ8dqj6Nckepa
	 LhmRxQZBu2TiINC2QxCN1h4Y4aLrr19LCOzmpfhG8BbI5ffqfNxNu/hdpPMPfjwPaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O6ttJb2T;
	arc=none smtp.remote-ip=95.215.58.66
Received: from mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FA5606A31C
	for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 23:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FA5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O6ttJb2T
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aRZXBTTmpzDOhrQ6Op5lm/+x+oqvei6kYDeT7cwvV3o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909177; v=1; x=1796513977;
 b=O6ttJb2TT45uCjHVEk91k072lwSifXB29svSwDG59kQdDw3VvEMNeKdk/IQLGTZnYZBZ8nWq
 k+17gPZD6OPaq9afO92/s4EyUTWc3tAGb2Bbt9Most6VtlYmYZ3dpmJjZA+QTjxLxiO/r/0x7e+
 l5oHbtPi2BYOXWOvO0olLMg4=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 77b6fc151041e982;
	Sat, 28 Nov 2026 23:39:37 +0000
X-Mizu-Trace-ID: 77b6fc151041e982
X-Migadu-Flow: FLOW_OUT
Message-ID: <2913d329-5c12-4643-9463-aea18aa44722@linux.dev>
Date: Sun, 29 Nov 2026 07:39:31 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 24/27] selftests/damon/sysfs.sh: add basic tests for
 admin/reports/
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, damon@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-25-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-25-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On 2026/11/24 23:36, SJ Park wrote:
> Update sysfs.sh DAMON selftest to cover basic file operations for the
> sysfs files under the admin/reports/ directory.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Gave the sysfs.sh selftest a run on a riscv VM with this applied, and
it passed.

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
