Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551572;
	b=RDHlrvLVKZi2kkw/LgPAW1Hx/7x40wYfsfjOCTGv7eLa3NGQFbHLT3RRuQJuvljhZ6GQ
	 lrIULkU61Jr8SVlQeCts/9rHW0zrxjuPtwHd9nXBi57gX9UhCuogFo6tstXYyZgbQdFTj
	 Ob9M2mbgYKmuCtE2eXLifJOZk9Mb6alUaYVyuhWNyCK+7ASRsPi6Q9nV7/UuMmoiAmEqf
	 7wo4+M5WvCT1VaH8AOVpCRCTkMOkgbnQpK48PX5tq8BRmDOwBnK+zUxS3xc6xLwiSQE9z
	 YashOQEfhic1aeO/E4slCdeK55CBGMYmdEYO0rstNLjfCn+cuFQepwCtwTPy5sFg6Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
	b=cYgmN06W8LrIKmD/AUu7l83r3Vnb2ave+NjTVjz/KiIFAiN9l49CsCbrFKh4lw3jTHtQ
	 yf3qFV2hmhnlrzpmLHVuY1cDpqm/AMHloarKhpsrjJ0mBerXnlPXbpK3ByZR5O4QmxW5H
	 R/E6dlti4AQJvMqgly6ncFzXnsGEUQBIEKz0dkhJ1jGLcSfiaZXrw3fBGacZAyhG7mCN5
	 Neu34wc/2xlcOuxcafKM1KpPOBWaRZc3sUWHyPLN1j28l1+Wm3H5K9Qy+pe3Ti3m2zwq/
	 rUlwMHaWiGxJqRvO91uRhalGzJF2GNaNn25SOD1sr7z/ATKNKK3FolYNlMTu8Rw1LCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9tqtmK6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/u0rfHd";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CADD606A322
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CADD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9tqtmK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/u0rfHd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aZLl2052795
	for <linux-kselftest@vger.kernel.org>; Sun, 6 Dec 2026 10:06:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qRT3UqBkD3Q5r13n8ozEiC
	h+SbIN5hNA57MIGdso4mI=; b=J9tqtmK6/eA/kjn20W3BN8l1crGHz2mUQ6bm5e
	kQrnZ5tofKaLLSqFPJPDTvKtlDJRoNOYfGlcyOkJxBdHXZGqpqORQvDWbiXj/tWh
	vFMIvTAiLqlOYNPhBZGsDQfTksQYPmvg/WJQ+/17m14uecKHiDpE9/YKmCOLaNvT
	f9YWvyIvXDMtBNSF0cjgbpGAaG6XZAZiZPjLd530t6K3WidzsHpYPJKC8vgh3nB4
	T5tMgHTkYRtK6f3FCHXLcnR7gyD9/BItEjC+KgkOlM6iBA0BRCPg2VMNy+MqDy57
	o3juwWomC7H3xwEG6fv5JG9/dYzAEpojN+52mrKreXBohJEg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvua0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:06:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so7710161eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551569; x=1797156369; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
        b=O/u0rfHdlDxumodFVPWJXu9u26E+mZE15G6WtXHSkCxvA4/rYU8l5TPKeciGe9/tX/
         0hoD7+k9VEKRrx5J7KBM+NLQPrY58G/nB/JeKF+Mz+qDaWiBl99qMD05CoDPUA8VA67a
         10BFiYgNS2Lfi9PvwZUhohQyjBgLCcTxBVe8USoIvkfQz5Q6GSOQ1vYQPw8cC4CF8ft9
         AMPrUoNKIBe54HMzX92AUVkfHdiAjE6Tf5Mfy2sc1GWHmjmzI/at3bvYDbp/dtWhgwyx
         6+JD8UELss7BG5Sfjytwp9dZdmwDpqW5+HkwzD3i4WftQaDnYDxY4LhSAqwbG5diwvfk
         ok+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551569; x=1797156369;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qRT3UqBkD3Q5r13n8ozEiCh+SbIN5hNA57MIGdso4mI=;
        b=nuXti6mzx3a8rSwBN/V6Zd51gRNLnTHLypSy/X0N3M3kiYRuwB8T5gBVc9sfl1GvGm
         PuXEX7pjOeLNGmQRHdbvzrdg/EvEq7V0G5xXiIX9BK5eMj2uQIsNcj6NDecwiqcbsA/C
         PS94ILfdk9NqW0Mmt8iqaGFLn3nxqC49J/yGQvR3HHkydJXyDSWgQJQVCzLP7lsBVlTB
         x41aweXYO58FKZ2li0HfbfW8sV9GTK66lTRLzqMwyPvDdb/mkEaURmwepr4BwGgNr57A
         ENTjlf1kd3YyCBj94ve5jAt3fYOwMzgim7YigYzjUQioK5emaRhSSFh4SMvcItLQp0U0
         gq1Q==
X-Gm-Message-State: AB4q+uHi8FFN1IcafoSO0htdefomIfYnYv6jcl+7hK7GI6xgrcUGllkv
	R80x6z5UmgKvWD6HKLT/Kp1AXynN/kwn6Ok2hCgxzgu0bkRILVKOrPyr2Up7c3PuhVCB1PnEAB5
	WDFPVjm7TuGevb3ZgLAOvJ3LbQxHczrg7ZevfGCnWOztrQcltwkZO+Yjh/VyW4OggAnLZWvs=
X-Gm-Gg: AZFdTZeF9shQVCFDPIbMBGvYt6bQDolBULsJkvqw2+ergqUKCS+tmfSngQLybQ1/OBF
	Isgg0INt8DDi5EHvQMLMCfrC1gmTOWihxMjHfs/JWbzlPG0MOG+OI2P8UBMQgZ7JbWG1+bNgb6I
	Tod3oauPA+GRZNfdtIylS6YPkhhZ0FUjfbawXaOj95nvsHVNYfVtG/00FOodUkxh5exbfL2XtkN
	G/QWoMGh+CgWbnrsnqz8KrcTv2vPpigUFUnXK/rBrncTJjSFA/AtjAzqtDXIctpyfgJeqCm86YK
	/dboFEbq/nRUeyVBRoPE+1PQQ1Q6TovAiq0SRIpC3E/ynbgT25g/1BCMml+Ap9l5lNao5atchPM
	fnmeZ/t/HJaKWxCZOJ+B/+1MQl45Gts8mUVP9cMozPmA+xN9AnV1Jh8jjX2VqZg==
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr7462838eec.41.1796551568951;
        Sun, 06 Dec 2026 02:06:08 -0800 (PST)
X-Received: by 2002:a05:693c:63cf:b0:387:4332:d3d1 with SMTP id 5a478bee46e88-387521a1addmr7462814eec.41.1796551568231;
        Sun, 06 Dec 2026 02:06:08 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:07 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Subject: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
Date: Sun, 06 Dec 2026 18:05:44 +0800
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4Xs2TXQGFB+xXAo66JrAtRtKSSEf
 7eIxzeZebOCZxX2UGcrKEfxMg4JilMG9LLDk1EeicHkpixMXuIsDlU8RYzoglpi5MXZYR9iRV1
 bpqi7XQ0khVPuZPnp783BfmrfTGF3/hvKnyn9hqMGrfWMNPa9hDqL1fmCSgaabfsC97PvYKwAA
 AA=
X-Change-ID: 20261206-wip-riscv-v-ptrace-expansion-7cfb6acef982
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=1221;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=uXkIrLkr5pNd/hIiwffu+Ku6xD58x8OoCEP0F2Mymj4=;
 b=8KtI8RTvjiuCHC9ZEAsrCju0UjMdquoEhiVR7u50VAQioYIQUefFo1JcU16XrJVUjtjx5a0tA
 A6k/Psnx4/MDXCn7TFIVmDxxOfk32Y6xm4RPQoxjJGepunjtmnnVtUG
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-GUID: YzRual08V3fskcapMqdlZhIVwuJ08WlK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXy7FNybN9joXh
 o/swqfluzdLbBxc7rfLVwT4jLSD50JDCGiERG3vylrl/NI/Xcx+GzzsR1QV83tca9GusrKGJMmK
 zCErNCIXu1ZrZ52M1JTh43peqO2siAAUczgtEj7sqX160dXtsAZkXaO/NFTtcT3W6nRJSy+4RDD
 D3+4n6rgfLtariMCiqBhNk4hwN/JTIA1yOeuqXG2cLl8YInAJiqGSsPjsZ/6YujdDSxoLMffkF2
 m9nc8qDGLzRl6sFWM65qa8ip9ui1QBYoFT4Y9k+FoxfrxFyni6bYZQoSHINCvO69Gt6cqFa37hl
 up7s9Y2cDY6RKZeUf0ZW08Xvf4V6l7axI4vaxG27kgR4/hZkzBgsQT/XDbXau2lPeoBOwZoWkQU
 8iey/bv0ADEG8/YQIOMC1QDN4qfyWrSvR+9HNELDzmTnbLZPR0mlsQIfnWN4O6m02dkFBOyn71u
 u+xHHtVQbrKo9KqFepA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b153392 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ZlvNzxXQ60koJzHj1eMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: YzRual08V3fskcapMqdlZhIVwuJ08WlK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXwwk+RRTenHwy
 j2tLdAHWGqvn8Z5Cwnm4zCFJNM+k9TdTuiH22TN4FqKIMq+STqju74dR4FehqU7mn/zUddYWDKH
 +rqOFt/q1hNcWQmlsZNNe4HherMUJLE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033

Fix a false pass in the vector CSR selftest. On hardware that does not
support e32,mf4, the test can mistake a SIGILL stop for a breakpoint.
Use e8,mf4, which Zve32x guarantees, and require SIGTRAP at each
expected breakpoint.

Check that SETREGSET returns ENODATA when the tracee has not enabled
vector state.

The existing vstate_ptrace test checks only the first 32-bit element
of v31. Add a test to write and read back all 32 vector registers and
verify that a header-only SETREGSET updates vl without changing the
register contents.

Based on v7.4-rc2. Tested on SpacemiT K1, K3 and qemu.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
Ze Huang (3):
      selftests: riscv: Fix false passes in vector ptrace CSR tests
      selftests: riscv: Check inactive vector SETREGSET returns ENODATA
      selftests: riscv: Check vector ptrace payload and header-only writes

 .../selftests/riscv/vector/validate_v_ptrace.c     | 175 +++++++++++++++++----
 1 file changed, 147 insertions(+), 28 deletions(-)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261206-wip-riscv-v-ptrace-expansion-7cfb6acef982

Best regards,
--  
Ze Huang <ze.huang@oss.qualcomm.com>

