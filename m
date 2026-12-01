Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106922;
	b=Lk8R66IposopCMB0hSioUGPdPmo1Nn1K9Svu5aFqwXh14hQMd3GPyCC0XcIEZAQ57RcJ
	 g/rTbtGJxiofGRVXTuiACL+nL0W8GfzD4W5mC5rD0+Df4Mt2z8ubD4QSE7TBmHKSarJco
	 oTtULRI3loFUuoDq3wKrYFBfPJdxOckPL566xO+ZgFOz2JmZ4dbdP9H1voL/uh+hvdiTK
	 VvW+gStdcFmHtwOVQggeOvOzYTk7uTS0uAlRwTE6887VhUQtLaZrZqwsKRX8wI04jNi7E
	 Hmt6y0pjkXkNKoSoYebevLPPmfsMv/Bb6sqCD/+MnDBsIKDvXpwUSGmpAcHnBNMThVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106922;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8OTAkDTAikCHDe0yD/WkbUHWrDsVm0ZAYeilK9NsgsQ=;
	b=1Zx1kC+RKZIWkp3ob99nKHlfO+XKoPHXi2/jKDJ1O7nmEJcGIdJ71Q6lU6ZjbnJBXLzP
	 goRAJXzSY1do/aGF9c3qzfSbgVZSaw6fngZExHxi6sPOFSUlXxuEH3yRHUGNy7qvV50PD
	 xJUdL7tc4qSxAFlgcBJkl3o3+6f9voMJSQd7XTyMM3BD9X7ZHq3gbRtlMXoL46/WoyzYz
	 kyytHa+S9PjTEqGV9LelPiyt9e8vNWj+HSKvLC/TL0NQG65gBTq9nQdmbfxlWgfMVHD9M
	 3K5czKSBmmzqYaEDBA37M8ZZ/Sp+Mcegf3y7BCpKs7ZUDMxc9ZhgJgGZeH3fFna3iqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XzzJrBzQ;
	arc=none smtp.remote-ip=95.215.58.230
Received: from mta1.migadu.com (out-230.mta1.migadu.com [95.215.58.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE659606A339
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 06:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE659606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XzzJrBzQ
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8OTAkDTAikCHDe0yD/WkbUHWrDsVm0ZAYeilK9NsgsQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106919; v=1; x=1796711719;
 b=XzzJrBzQcO2tPgd4JdQ5THKZdvG79MyLZT8+xKgTc7Mk25+BGSUynalT8Q6IP205wzPtH2Rv
 Z9JxQDleHeoEQjAF8GOyoGv+u85SKfw98GXWt/IZpOVwFfvH+7S33130akABh12IivNmzWm77aQ
 inTmKwy+/jM9cXM+ujMMcJU0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ee6bc510102f8f40;
	Tue, 01 Dec 2026 06:35:17 +0000
X-Mizu-Trace-ID: ee6bc510102f8f40
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: alexei.starovoitov@gmail.com
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	emil@etsalapatis.com,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in test_buddy_alloc_free
Date: Mon, 30 Nov 2026 22:35:08 -0800
Message-ID: <20261201063508.51277-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
References: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alexei,

On Tue, Dec 01, 2026 at 04:06 AM Alexei Starovoitov wrote:
> The answer is the same as in June. Pls upgrade clang.

I have upgraded to clang 22, and the build is fine without this patch.
Please drop it.

Thanks,
George
