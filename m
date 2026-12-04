Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405551;
	b=FBOfqd6xNnm0/v/i16jdwFt0shrIVMdWN0p2EDCgRduQHSIzqs6LaoHSjhRWBj/eDZAh
	 44A/I8eiLDbyHwjSbllBulORP49zoiAf6eu5P/T84SagOR0vprHa42bsTY0J/Y9B7ZQex
	 Ka36a0oku7tUVbhVVHoXfWRw8q7UecQE8i7Xfi7woix6Bp5IpXXvE4TpDV0ZDIu0Y9Nw0
	 U0rHu3oR/h7drVy+WsQatZDJtqECRhLQ2Jser4iVx8kK1xHa+NIqkUXPcNvKmu/TKcWnN
	 uG+pEk/LnLzC0rOVof4oeILdPCoGLiLZ30LPk6+/EX51bwMXaSdHdTUOjiv9LXmb7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
	b=TakStb9oB5sob7gwvLQs0Z+caqJAoWTDjkUz8gI97gRhqXTIbni8jt7pEB3Fp9ImpIGx
	 t4TTJKgcLdi41kScp06ekrF1fPFKvBHHYmeLJ1743fRWyvqdF5800hssOgHQKGyVDA7W4
	 uWilTDjKXtrJOz9UdMRISAN5B2HB0fpS9yiM0q6ZgtBREW5tLpQFyQZoPxrw25KLIFJ0I
	 SXZPIARBGcXF2ESrOG+qfXmLHypswJSkAF3o7HRFX3iYivq3vh99MDO7EPCCjyjiQRRkY
	 E6h+VlOfGq+mWMgAWAObTLrQWvzUM8Aqc4/iXrTKTRzuHUMMX8IFPC/+yxSUbDRGHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upaz+9z+;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC870606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC870606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Upaz+9z+
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so141332a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405550; x=1797010350; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
        b=Upaz+9z+oA77D6DauLzcB+pAO+zgWQwxPVPXSnIADQvKEi+aCzCAGLprWEhZN69RHx
         7MG52Te33oeP22HGqkVI5NCOnBiNDdxVnkYnzdIh9OLPfpuSqT2/nHPNM6g80W6NmPDD
         Q+ebxMeZPjs6ToTFWCRpz9nsarTarKdkaGNRKJBysdNfZBAi1weiJH5GvRTxT+gXoPyT
         Tjslbc1vyGdNL05EXJkjtyLxGCBrXEbXvqvGvu6SN0+XJNLzFsBlYiH3G17SYdAkwI1x
         YKzow4QstephBb+APmFcGUGfGbnwUwDlZu+9dXoWhxGrvZBsLRh0Om9aRHpXaRFduP/9
         HkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405550; x=1797010350;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5NRbmdhCpMSHx5N4ArqaTZVzcHQ/dXEcFRUQ94Ns5A=;
        b=iBwDjAGI4ZwJpk15l0usRtK9ZY50Bbj9QYnvtWoQDCn8vqywG6eO7AfHIm3mSK2MIe
         TNt9Um19/Hyl9IUHd6t2yXqqUa0k5etng0ECj9nHwgYDKBicZuD6gMCUr7m+HurwjpRx
         1Gt0oGousdcV67cryAPNN8z7btr2a2KdSK2RKxbMVjzexgz+ChVxMbaXRixD4m+IgJBq
         ASHRBZQ4GbKB8Z013QkwqAWh7ncP8Zz7Fp8HU4iWU6tYvQbhU60ZQc7Z0GVbMzz26xc9
         qCt5dTi/2fBUN9HFKw2qVHizoyAfcyjDklqB6Eb4WvKO9FknBdnIT9sf5RwGG+Crvm92
         wpyg==
X-Forwarded-Encrypted: i=1; AL+hErHVY4eWnxEKe+qooR0s+Vpa2MC2OSJayltVBJLr7pKiqVYwOcIVhQWVsw5cFDl5FaqPB0e6DEXnDoQmmSCq+HA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDK9d51mywZ/+hLe/ccUgZ/j9BgLbmnmlQm1KrgdbUuc8uxxIZ
	OfUrMl7hozWBj1NQRGgMU2JbtEYqUzmjZz2SVGoHh/MW3saZZnO/PdKe
X-Gm-Gg: AZFdTZel+8FrNK7XzaFONXhbeLU4lRNbVWbLOnFeGWgeGYPkDgH7UH+po6o3SWqDV6A
	F/nx1fpXdzooqOE1nCUKqxHFbubdGv1kVbZtrD3sSVtOV6zrTQgmgbWF2vriSIrsia1LzNpmfGY
	zceTMa6yqGtsCYRLC551tdf70aNyo/7SrbjykeaqQO5rxLlSL86dMcmHL/JqJhNJGbejT56Zmal
	z4ZzIgoFdAnXKccqzWEYTlKuCIfaIJDPHyH8oNFFt+RG/szagYC2yQUqRh94NcQvUYzhMBPxvD4
	Q2KpXPc65Koc9t8XmKvsMbGcr6ZCxqFqVqYx+yVomCJ7EKYeC+y7OxzCRtoHbHAJP6WFrtAqfEv
	z6qs8ISt9PO3dAMi/Ty515LbqIo95GJskGp8w8mSdb83jdZWD4c8Z0zJfYK6WEAwUEvBy0CNuA0
	r+AZKeXYKw9POeiNbxOTyYOknCKOZGrC1r+EhhNf+dV87Sa7m5QQ1GTKx9d8bEQEgPLOtNjrqln
	oQw4N5PywhlXKYdA69Ef8Ym4hBTBQBfCgkh2BBtmCUwlqEtXftolvkI0ML0SSyFBQHS6T0yFei/
	DFh73oHtvhoT5kFOgI6sDmO91Oz+HX/K8a2SyhsArFzCjSVcEz9xTIh6Pm8=
X-Received: by 2002:a17:90b:4b87:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b5e0648cd3mr1626667a91.25.1796405549929;
        Fri, 04 Dec 2026 09:32:29 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:29 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:57 +0800
Subject: [PATCH 1/4] selftests/mm: don't wait for a hugetlb reservation
 that is expected to fail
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
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
In-Reply-To: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
 Sayali Patil <sayalip@linux.ibm.com>, Zi Yan <ziy@nvidia.com>, 
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Li Wang <li.wang@linux.dev>, Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3

After a synchronous write, write_hugetlbfs_and_get_usage() waits for
the reservation usage to reach the requested size, even when the
reservation is expected to fail. That wait then times out after 60
seconds.

The "more than reservation" and "more than cgroup limit" cases, hidden
by a stray 'continue' today, take this path. When they were restored,
the hugetlb category of the linux-mm CI hit its 300 second timeout
after three such waits.

Only wait when the reservation is expected to succeed.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b2..043cc1b1eb5f 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -252,7 +252,7 @@ function write_hugetlbfs_and_get_usage() {
       "$cgroup" "$path" "$method" "$private" "$reserve"
     local write_result=$?
 
-    if [[ "$reserve" != "-n" ]]; then
+    if [[ "$reserve" != "-n" ]] && [[ "$expect_failure" != 1 ]]; then
       wait_for_hugetlb_memory_to_get_reserved "$cgroup" "$size"
     fi
   fi

-- 
2.56.1

