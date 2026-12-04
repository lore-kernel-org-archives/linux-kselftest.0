Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405556;
	b=t1eCXm2TGoPglcLEjkQRjCeWGcoT1hRO5Mbeaotvq+SNId71ojyrPluAkif7p7FTFjvT
	 ANcdL5iDthwHv2dc2bRz/MZKEygNybYFzSfMYkccnW0Trz+cZt3724d99l4e+jeDIbY/g
	 xTYgo/rSwxOTnU0kKB8moPnk4X1A8H/UGFH3unMxqnkliEoboTs9Ym+edvKDQs0ZtRfwt
	 01CV48pvEAfNS/D4H6ZJqZlxzLDUY8qd273kJTnxTRWn7YiPvybfiSKdZM2zqW/DKwHjq
	 wjzm9hy4060i/DzJh4Ew/37t7+YgSmUVvvnfWCPcSdLGYg+wHCYOmUs90vB6kZsUx3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
	b=E7pXvPM8fex+YVHUQLdeITb+31u84tMIMhfvIykpExUFtRZO52pyOeuDD+Vpgbrn9q7R
	 1nodx9AUBEVyygK67BgpSBZ/mNL+8lFtFoE7IhZgY3obW1+3fjEZxIbCKEaV5nEKmuk/3
	 tXKrbDsZbFKfmpaOUg/BsYf4VwqzHj5+5JYf+2rqOLLDIothlhqYoe6LgcR4eGztE3NSF
	 /BE2EgM6rBjoCyHnn04mDMuL78ffYCGLMA5haj36EPZlHbf+HTi8lZTOcol5JqOy8hhnN
	 KmCgEJrGgjOCRAVDFKHFOeheH2A4KpRYJsfsbbvPuVTXNfwJ5V59948RebbX2mmIZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDw2Mdii;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D08E606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D08E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDw2Mdii
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so876202a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405555; x=1797010355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
        b=qDw2MdiiEhY6YMvUUygo47k29xYdFdMvLSUSdychQ6BMHPf8MDBC1CgGBhWl8W54TD
         yXfarfEV/BDJ6dKInon7GowtXYuvyhaO8t11L6JSQQNWUy2q/NUWzy6t1joy5XwZK7Ts
         H72iFYo7fAxbz3/2oeNQ8HgSf7p+e4r/Sz/cR5psLbGZx1kFzG+5UR/XPJlBXDngVpg4
         b81CD4tacDYEDrIqo16OkM32n3ET71ZQ7k0x/rwj20yeLOCTlGZ1Czqr1Sl5Ml2nnS/o
         vf4gpca3EFW8C+rlOqvq9UHsPsuzZSAmvrhAX/YRaZn1we+UGFUBh99ZRrtjNivSJuk9
         aEaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405555; x=1797010355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cAylOfFlOkDWPWfpP0t+Ot9lyeJcKLyPIbIkklZ4as=;
        b=1+5Zb/vRYpbl2FHVAuzcN7WnrX/vJlvvnOJP9BwHYiVFs7TSIfEGDvcHp/dckyYY4n
         wTDL/wPKI2bDq7B2/OKYdZ2U1xKvMChclXVld5bAOWnd9T6gpUx4TGyTVF/PhOlgfv7y
         k+iGDUdVK+4+ubwdJ7nMe0ji3J21j/C9IR8vHwgo0UetWcaIDKemvehpsFpSaPup4piq
         G2BX2u4MfEa4g8YsQ/zy4lChE6J8C2fmWcdOqHkBPlKAk/ooRS8OW/bjrrZalSW22lxp
         zRF0jF9TEgOJ0vZOdjhVj6iau1q+BxS485IdUQ+a/Ri/RcJahCCfeisyeM2l49MSYoqk
         hKHw==
X-Forwarded-Encrypted: i=1; AL+hErH4wvHdGW7Fq350oYq7DbgmKbufE/Lj/dbKVwj9tzq+VuLlbQvgXsWVqlLY/gsIN9mHcJIXaeW1v8CtrOL3D6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH252ayLM5FqiEGhqUKD8lDhUBrjxF7r6R4E71KN56KSnPeU9Fj
	dNE8SNRHCK9HPpUQiERn4dXQVergWyPI9TyAuIXC46SantPfRYu0saTy
X-Gm-Gg: AZFdTZcxTp6K8MXaFCOGrBlJHYw5RQJS+wLZ0yCIWPVSMVXICQkjoV/YaXsObxBCL3m
	htlrRpudcdJJIlf9xm9SVK67mYkxr1RNQXJV6xJVTrcw9HRBeqajymbz8fd8SV9vJbDmJEDLhnM
	1krH0xSOQLWYxgLatfkfHIZqoUWMKYUZcMhuHMIyBbXbENaOHaNWLTQ2Fyx/r0J7ijxV9fOWLcH
	94vvMOwKgU1/QVfzWnekS8UFZ/cugqhJCuEGtbPVSYSaQXj1u8OB6Elatwgkbd78AcwCTiI+651
	qzW8UUR7KIs/VsICoCUR757koyKIRxs3lhQ7ZJr2Yd9NYHfo5RTrILCQBsWbgjurHwbUv6D84A7
	ii1pgA6Rz3xDHJTUzUjhV9s5gZ/MXxRY6Tff0drYOZAUKapVRkLYYsvLXWdzNSH2z3tusQEAEPD
	0lWC6s01kez29ViuL9CHYAt14qfzyragoiH/a0WaDc6RfJ41gi0M44qtMfmL9/VmijHeAuMJZlg
	ek/ne2/W+ZS3BLqNA2RgRueyq/bn0iWBmsOr3Udi91kSGWOhvW+I5Cqz8KUD4MRCKiz2iodBKwo
	lFGYD9L/BXtrRJ3cvTuKT57CwWDugiNSLEVbZw==
X-Received: by 2002:a17:90b:2802:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b5e0688c99mr1691294a91.37.1796405554382;
        Fri, 04 Dec 2026 09:32:34 -0800 (PST)
Received: from [192.168.18.15] ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm4993686a91.16.2026.12.04.09.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:32:33 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Sat, 05 Dec 2026 01:31:58 +0800
Subject: [PATCH 2/4] selftests/mm: don't use killall --wait in
 charge_reserved_hugetlb.sh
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
Message-Id: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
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

killall --wait checks only once a second whether the processes are
gone, so each cleanup of a write_to_hugetlbfs process costs about a
second, although it exits right away on SIGINT.

Poll with pgrep every 0.1 seconds instead. With all test cases enabled,
this cuts charge_reserved_hugetlb.sh -cgroup-v2 from 144 to 62 seconds
in a virtme-ng guest.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 043cc1b1eb5f..92d6a66e6a84 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -286,7 +286,10 @@ function cleanup_hugetlb_memory() {
   local cgroup="$1"
   if [[ "$(pgrep -f write_to_hugetlbfs)" != "" ]]; then
     echo killing write_to_hugetlbfs
-    killall -2 --wait write_to_hugetlbfs
+    killall -2 write_to_hugetlbfs
+    while pgrep -f write_to_hugetlbfs > /dev/null; do
+      sleep 0.1
+    done
     wait_for_hugetlb_memory_to_get_depleted $cgroup
   fi
   set -e

-- 
2.56.1

