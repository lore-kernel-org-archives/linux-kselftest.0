Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017182;
	b=iVjL+ouyPG0fiAq8HDfMN9MyD+jTlofpA7/k2X9upwhRDr69BH0jK3+8Z+/sSGMNKUqd
	 3uYeHjZV1LrBOYTaGexrDPmYzpVxCCdw41/kJ99NXPiF/Qjf6u48T4E53CWfHIQid8ZrB
	 n/HyILuh1uG6FjUpjviyDj4Gr0cB6Gxg/DXAKe0EFJtzVngMHnrh11YdZuhMzykJq/kgo
	 +hoO0GM/QdrhYNG6mvTtJ99KZPpHJocHitQ3tb1+K3TqSKHswVysfESGIgH8lsD/ayvIM
	 w3YdFFim+85/q4o7WyM2vZ/47k9ulUPxU1FMmJn7qxOFAIv6G9SjSVQ+7dn4CmXMmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017182;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=3KTyYB5xLzpPvCPijBZP4kr2AIBeS4rDqRykNV2fEEM=;
	b=G70GgBVAJiOXRzy9abcg6V5IFKDqOP/AihBFcJE5ZJaD2pBXWhxy1NXOiIIazZbxA2DZ
	 F6gYwJsrY8bcMTgoX4Q2prZUSHu/J4yIH+misq/O8v5kjxcCf6Gce/dXBo8hnBv5CopSS
	 eRfXOG76KIKGTJmM97CR3rypUwOqqk5e0MFb+5Jey4C6QyNCfObGqOnLni6CvExNJEbef
	 QnGpYDvgOPn4tqcwfOJEgYsl5hQccKI5ZrgugG00dtCtaxweaKpla6IAu1d8wUtrrIdfi
	 tC7KAaHseuKKuEzBlOKi5pBMYbJtpzOI/C4C3q0cfG2xxxbNUUNywuL5y2j7dVBa3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=ZT4Xb7In;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6268D606A31C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 05:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6268D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=ZT4Xb7In
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796017110;
	bh=3KTyYB5xLzpPvCPijBZP4kr2AIBeS4rDqRykNV2fEEM=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=ZT4Xb7InK70aZ5lIO0i8Vkm1bm0AanMLNnSn7nWNmfqxnkIizsCctOdPu8ALbnc2I
	 U9mHtiGS0M/OJ85ikToiyeDQR1YqgMY8l1dDnVd9PjWwODJjJ9P6bYF6QZZOntjHPq
	 RSznABygVnjKHl0RxE/GSyLW0f+lgC8DKE9riVhM=
X-QQ-mid: esmtpgz10t1796017109t2d18e27c
X-QQ-Originating-IP: AbWcKxE/ZX/xNicK2dk3M3deMNGITP3dMBOEe1MuYbM=
Received: from ubuntu404.. ( [113.98.201.214])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 13:38:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5041811747078848254
EX-QQ-RecipientCnt: 10
From: Warren Xiong <warren.xiong@ugreen.com>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: shuah@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Warren Xiong <warren.xiong@ugreen.com>
Subject: [PATCH] selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions
Date: Mon, 30 Nov 2026 13:38:20 +0800
Message-ID: <AD4070258BC5165A+20261130053820.66354-1-warren.xiong@ugreen.com>
X-Mailer: git-send-email 2.43.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MSyoPQEuxKCuJcaRrNAMKt+VDPi5ZTYLXHeYPnK6uULb0J47zyIog6yg
	AtjdckUnFxfKdvzHkYQFTgaImaJ/s4OFYSRsJ20KoaauUHk8L0QVYgF3ZNP3l6GMV27/Hin
	44n3YIqquoIlOITu/FFSnKbvK5VftoGeal1IBD7Y97b+Jpn1tFgO5DDukzjeN/PYeubQJ2Z
	pakXlE8SnoFiG/O8jmzL1S2wTsp1BKXFjQIdk7nyPXv2B3od1srQiMu4QsEtu0Raf7QoqPR
	Be22BDAlILf8CyQGXPEVOJoHtqY07U95gpgqSFaV3He8lvU0HWMy/lCLTFUzJJO9akYEzwp
	beppUIFv+xFkRPGoxTWvanSNYj/BAGvr9VdCThp7wEdeu69Mr1kn03wZgVruNfIgHowyUJ9
	4OHt6se0R0NktNy+JX336DldzLapKXIPibj3RXaRBa0516/2ISZgGvQBe4Dtm+nRvRM2Htf
	y/fkWMGdScrXbXo37OicYZQv8nwCBxkg/QEH+n2x+ogIZdgl9QlmiiMX8xqR7piMiZ5sH8K
	GiIu1Q/VRz8EtF3U4t3brrU5aLghMo7jeo5VRC1XRMygahhYIK51SJbu4WXAPxYW8XX5n5L
	3fzaT+JemOLqu9fbH9peVKzlQlxs208WEzI6aImBS1uxCAVX8II7UxfjHhfmAXldVpTY2RZ
	KywD4fE6HhZatCpe9O3sLSzncv9dLgCyHyLXRzhWm79INF1NnM2O6rG9wXyidB9iXAYF01D
	ojedCULQtwwfZyo5LCxPLOXXTmwlGUHA9MN2TdOK/OPOjFkRn8dQk7dbVPPcg67aJR4Js8e
	jDhrB8M3jw3EWYo0Nt8tMBdTrGXizruXCDxv7RKFklgELA5+yF1Vra8lyXTRvhzeGn9Cfw1
	u6lai7di0AgR1qMYsEP5x6gUH1etfKyEf7jM5yIt6sQL3zthRtrTRAtbxOxkWXZatW+0DMM
	1BXuJmTtmNE1Ktu0zDD7Jgk/nKlielOXRYPRFTesVG28Pca80hu99vqGkoMrLVpTwBXt5KP
	y00qzc7CFp8I0a77h5eGDYeoqpBGY=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

The MAP_FIXED_NOREPLACE selftest checks whether overlapping mmap()
calls fail without verifying the expected EEXIST error.

Check errno in all four overlapping mapping cases to prevent false
passes when mmap() fails for unrelated reasons.

All nine tests pass on Linux 7.0.0-31-generic (x86_64). Injecting
ENOMEM with strace into each of the four overlapping mmap() calls
independently results in exit status 0 before the change and 1
afterwards.

ChatGPT assisted with the analysis, code changes and test design.

Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
---
 tools/testing/selftests/mm/map_fixed_noreplace.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/mm/map_fixed_noreplace.c b/tools/testing/selftests/mm/map_fixed_noreplace.c
index 11241edde..e9bb3ce94 100644
--- a/tools/testing/selftests/mm/map_fixed_noreplace.c
+++ b/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -95,6 +95,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:1: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:1: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("Second mmap() 5*PAGE_SIZE at base\n");
 
@@ -114,6 +116,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:2: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:2: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE at base+PAGE_SIZE\n");
 
@@ -132,6 +136,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:3: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:3: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE  at base+(3*PAGE_SIZE)\n");
 
@@ -150,6 +156,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:4: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:4: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE bytes at base\n");
 
-- 
2.43.0

