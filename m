Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710511;
	b=WZgIrrX/HCPJm+ahtocVTKwmGQdNCA0IPhiibADtJLtAfAStxIC+jA3V20IAtTQ3Vbe5
	 e8RjA3U6y7X5OKCjLrdSz65hGN5X7QBPigOVYViE4nce39Max//qM1ITqS05vMBkOoQpz
	 DkzAMUIe6OeW/UgGke35D9Q+HnuspSWR8jHm0/O40YW5EnRLFouqGrJNUqPAlNsf7ghpx
	 Scs9k/I8Rx/nnt/LE73N28/wszgvHa7ljpACyddKl1kpW61yPvkYT0MyFOA5osBW6TPHZ
	 um2BmlzdVO/ynNDvw//Nby619rLsES1jeUaw3tV90bao1LJr0h5AS/5I3bn3VC0roZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710511;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=OcGe0dU/10zdprTI3VJ/bOdYRAirZj7H32J5doU+ScU=;
	b=CsmPG1qsLq+Oq9P6kr3RzaSAOFdABmFryBkE+xY5I7dPxWtrJE5Nj8T4TtxouB1AKFcJ
	 RrNtsjfIeDlMUqeXaBNIThBD1SnJNu/UFXJlHZnDhiyEbaaDTcnsMaZy4qWGryAuqihbW
	 iI7FNjjBXlToi5+DP2yvQBwKpHntNzl9U3mkm9zlQqlh0j2k5iti/q4MQxW71uhIcHBGZ
	 mA3K7e1r7gZvQ78BnVNoIGrN1SJJ/9pOxsKSVPMSU5oeUMBBXPJmDk/drSlRf6S2Pr2aK
	 oj75p1G3EEEsIG+sulK8iECPtxXV2nIE9Skiq4Ut4PF0D/2TSrpJKuZf/KnkgqI04Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=MAUXJNwN;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63238606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 06:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63238606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=MAUXJNwN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796710431;
	bh=OcGe0dU/10zdprTI3VJ/bOdYRAirZj7H32J5doU+ScU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=MAUXJNwN53XhsXSZOW+QPEGmg41viIm68CeriqFRk1/TeuaArZ6I9p8eTNstQKpkA
	 mPWHMW68U6zDHKihx1dMciRGLwpzm35XA9CKkNMBsFhPnbq+/hhhdyHDpMRs3XTgfD
	 l5IcUyv1IGnOHWKAKY8X0qNusNto/6ImsFeYEa30=
X-QQ-mid: zesmtpsz3t1796710430te8b94b6d
X-QQ-Originating-IP: fKOe6JFwLNHICWCRqYWdx8w2X5LuenQcWqCNAUuTUVE=
Received: from ubuntu404.ugreendc.com ( [113.90.157.158])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 08 Dec 2026 14:13:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17433501307040869211
EX-QQ-RecipientCnt: 10
From: Warren Xiong <warren.xiong@ugreen.com>
To: akpm@linux-foundation.org,
	david@kernel.org
Cc: liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	shuah@kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Warren Xiong <warren.xiong@ugreen.com>
Subject: [PATCH] selftests/mm: check mprotect return values in soft-dirty test
Date: Tue,  8 Dec 2026 14:13:40 +0800
Message-ID: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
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
Feedback-ID: zesmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M9U6erWNshaGc3iUGaBvTNm3pkXuxXQAcYA0tviP0kOJCTuG7iNKR0w/
	6Uu2DFMF3dEDaMAFSFYNBpZOpCAx5RRjQHqDXYREWPxRvwVmmB+oY5TbGak1q4QvY027R7X
	52vLTDeN7kHGDkX+UUDBaWeouo/3GrDAlq9fZ6bLKppsKfwX2js+UXF7mIoVK9+4UxWKiGs
	uXFbulk3ifPioDzK4wnZLK1aNgegH+B+iM+5FafFy7yutYkdOgdDPesx2qbpzfkb1Ws6BFg
	OLa0plywqevndc/fOjcbuf+BA7w/0yA3zLOsHlgKQWD4HB3VfokpQxuUH+aNBqbAYAM5SXu
	voDJ4FDuBHwTV/27TOY3WGl+pZVXceHniPumxsjd5reKw4KjK1FZpCkZmKy7t/UpB3sFxwm
	XRQy+Kqgzh+duRKvm1rlkxwRw+rbJstcWJOZXmb+DLk77s4w01Q5UaeYxCUseY2s46qrerc
	sGB+lomewGSG0JtV3jVj7MyzblFp5PEP7z9hNC9ksnRjRmfM9VPyV7NjsH0Z6r7/ToRbYtU
	pm+u30s3brbSGQ2i2dsJ1te4DgV3Q9dVRVWIcv0pnMHTFh/6XWFImH4Qtu9Hz9SR7paSlEW
	QTToWc0qmeHTU19pN3nTJX5N1QMEO4qZ1S1o0b+xPy5WqqNhbaJQoQa+p6xzve1J1ywDJXe
	mfKeQBkWWniAXlhirMLEaWGF/1+INVlebCdr9jnKYCTWfS2k4ev/YOvPwYD88YVQvsJ+SOK
	Jyw/6ZJeNwFdAJsUNGPGSZ5Xw+eWGLJHxNRFRZWPwXcoURScWQhwsuIKinEVaqHaC1b7sOL
	4h4ZKjJ3VYYj4gu4hg8/dGSow8FLHquuYjw4eq5zzTAVgCHbnfYFPqqlqk3DkG0e7ul8YLl
	SCrVgzmA4a0JMd4sT15oOqFIsqm5p9ef2b5IRjs7b6jXkKPG9FcBz6P0XS2yGWe+oKpv7hH
	Cy6jvMlkD28FO1YsgWXUPBMHghEUQIakaCHJcoIz3JaK5CEefCSDX6pkRhJA3oUvopdA7RM
	37l6gLcM9FRSbqR+hpIfVo/QgcKeQcxSh6MTcv51tYTW/vmksn
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

test_mprotect() does not check the return values of mprotect()
when changing a mapping to read-only and back to read-write.

If the first mprotect() fails, the mapping remains writable
and the subsequent soft-dirty checks can still pass without
exercising the intended protection change.

Check both return values and abort the test if either call fails,
matching the existing error handling in test_merge().

Tested on x86-64 with Linux 7.0.0-44-generic. All 19 tests pass.
Temporarily passing an unaligned address to the first mprotect()
call makes the original test pass while the updated test exits
with failure.

ChatGPT was used to identify the unchecked return values, draft
the fix and changelog, and design the fault injection test.
The submitter reviewed, built and tested the patch.

Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
---
 tools/testing/selftests/mm/soft-dirty.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/soft-dirty.c b/tools/testing/selftests/mm/soft-dirty.c
index e6fe4259b..f9fdf0298 100644
--- a/tools/testing/selftests/mm/soft-dirty.c
+++ b/tools/testing/selftests/mm/soft-dirty.c
@@ -167,11 +167,13 @@ static void test_mprotect(int pagemap_fd, int pagesize, bool anon)
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after clear_refs\n",
 			 __func__, type[anon]);
-	mprotect(map, pagesize, PROT_READ);
+	if (mprotect(map, pagesize, PROT_READ))
+		ksft_exit_fail_msg("mprotect RO failed\n");
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after marking RO\n",
 			 __func__, type[anon]);
-	mprotect(map, pagesize, PROT_READ|PROT_WRITE);
+	if (mprotect(map, pagesize, PROT_READ|PROT_WRITE))
+		ksft_exit_fail_msg("mprotect RW failed\n");
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after marking RW\n",
 			 __func__, type[anon]);
-- 
2.43.0

