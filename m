Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551578;
	b=Hn506cfUJDnoFedzK3pdqJmPAZFiToMTW4FjT0vtTJndvbKJkcMCBDbZHSrAYRjBjRlG
	 nesEP4qoOvxKToXBelVlgUSGpoB2df7i0XcmlUXRinmtey2i51vdWjEg3FOgpFGwcjJuw
	 tlum29Kp7IRu+Rppnyf3i+l/Wo/ACr50nocCGa1zJKiPj+L5GBHO0D0gM00KI7U+Cbc8B
	 SNVXCVINceDNRZt8N7iyzOpCtPZlOfzPAAhZ0SHKkATkTJTyj77hcS+sDQpN7mLRrnKhu
	 QD41f01XNsaE87d7sGGwmZ+lnHb+X8kUkucpnWl8Y9zE+HxfhUH0JuN2G1khzXVr/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
	b=OEBPQy1fTFtyyqyjNAeb39m1PaPbUnGuMxpPc2YJQCTjaeE+ZgPKKHvV/p9gV5EskpLM
	 BhvJBsOx6Ni1DsfPr1hwmHeLnAlz/FLEW+I59zD8vTIMGqlOtIWxeSBh/20CQLOpP3LhX
	 CMAvY4dkeDFu26hNdhCfer3sP+Mne7QA1NgoeDX8D98CUgiTF5Z55/gN6yjJEhU4lp/pD
	 cx4uCCfx4AzjFGQqK/3Xijq1ovTus1Ymf3eY1NePzE5mKvvI1qmbRQxQflSNMK/9qsMjW
	 6t7rSSxdYL9f0pGkF7DdXRy7e+M4ZLXRGikWVPkoZFgSxK3mBUrXNjNG97xvLmAVa6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovnHOdiE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4z3mTHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A9A606A33B
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A9A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovnHOdiE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4z3mTHP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66j9aq4099071
	for <linux-kselftest@vger.kernel.org>; Sun, 6 Dec 2026 10:06:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=; b=ovnHOdiEL7K/iuYv
	gz+skRRf00dFLnYtRtZAZ5Xe+/ywa0Im+jLfBu043WsCRh7i1mMKea8S8hRKWI4M
	fxPqHuChw6W6WBtNCl8SDHP9z8aO9KcpLjcrfGomg2PtWoUuosbu/3b3UZGTVxWI
	ONYKfdMdRTIJfu71LtuGIUznp2lwZ8Y7ZRVCrH+Iw66hmzVJ0OjpFNMpi9NBZ7Py
	n/i42zXmQFaNaqeapY/REEUPAsEfIm8xzv3Hn4iBHtRq4H/Zy1duO6bBzQZU0d5V
	IVvPEse/8X39ApRe7Mq64DOnd3suivCLKSGaOV+Ux47zxw2pnExiPqnuA6pcQcoL
	++uXtQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3a0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:06:16 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so5171430eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551576; x=1797156376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
        b=V4z3mTHPIKZONL7PipDHmA9QynQEi952y3KKf0Z/hH4K73NF5YFi8mIby7ZnWXK4hD
         CxTAxpuCNmorhJ4OhOxjqsECfH5zEqP6E5RNen/RXh611luPSfu3+jeGEzlIY34TxXgs
         6k3t4sjcGacMMpgaOoVDUs2UxoMnuCJTvOayuL9er7WFQa2+7I571H3MP/v056P+O70K
         MD4VKDKG4bR26+kNq77P/AhbrRy5b766bXMH0B92GB9ucvFOxf58SlDTXMw4u8uvagEl
         s2UEq67Zg6Kew3uHqPUhk6bDP7XGJO5qWy2719m9UnXKw27AdYqr6EESNXfYuf2aQgTg
         xHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551576; x=1797156376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1pKtxYqK1Dal0/90roV5iSRY8arBpg9746/AaPA2Ew=;
        b=TCY7a29pQtlgFJfkojuCKYBuQbFFCgqPs5nGzzAFKJM/iELVwV6v86DI4SlcdRUg9J
         BTwAFTxa7Gm+6P8jXqmfSI0BOm3d3Zjt3W51a2qrOhJFD8F+issqLcXWro1d6CmDOnUT
         +LXqCkOLNTsxNHI3R0ajF02x1Ty/HpRMn3GOsgknVRm6KKkL6SUW8c8bUr62xP57V4it
         ijFpO7UYaBio1mfQXQMbIoqIm6UHBqCrLE3E0PkYc8vncOn9EWNanAQwz/AD3UT6ugZM
         YjWlU4d8rdQgL5Rk/HH9Ow1TvWl8W4BPByPXNT1oUAd2MzhyrIag8CiaJLRi2gI3VUbH
         X98g==
X-Gm-Message-State: AB4q+uGa3j0eywkP5Ggto4yRgdsYAI9Ya9hX3vKeDCBkCOpRcdGLgX2s
	19+XXjWnjE0gXc7Re4IaAgq/hnG8jey4KZmEtWGR9Dbu9JOgPdRzfYww66lID/ZIvp24Xz9PpsL
	9CSMk0t/cV5Nf/bhh/NLIzmqEddCxaeU21jpNUmolRgjpBVuWNUiTJGojYLyPBwvSFsDxQUY=
X-Gm-Gg: AZFdTZdZBeKoiXQMNf/UwqGygp3zv/QCEWauulg+RIOH0oZjYZBHANCMhyENo5og+FP
	l76xpkZJIp6OHt3igBUY+NSMQKsWNdrrV08+aJytKhgTXdAqAWxIrQ6BErpPK/29BklPHsXxUQp
	qWY7pUYoGwGP2QeYNwKkVNHsDxbOPgzL62HZfu7C7zslPJrjRvLrSTyXVBiH2+4w1hzQhuGC7rv
	qehLZFZCetYeoMIQSgOAXqNV6p1pqVpVkFO5ZpolO5mUjzT3cd/JjhCOc3aw3Gp2xtjs60i+fpI
	VZsKfY/jav7LVX9aemLOGnvxmi2Gcli2dpBQkEUfSQkbxO4ebaJU8FPAEJMrVuggWPuDiHD0Y2I
	mXTS7eFROOt28H/6n9nRJ0rNB5/DcEYVOum+GvEM0a18XPoKoyDAOIIeX1NTT7A==
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr7440358eec.25.1796551575667;
        Sun, 06 Dec 2026 02:06:15 -0800 (PST)
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr7440342eec.25.1796551575085;
        Sun, 06 Dec 2026 02:06:15 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:14 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:46 +0800
Subject: [PATCH 2/3] selftests: riscv: Check inactive vector SETREGSET
 returns ENODATA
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
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-2-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=1030;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=LbwlFtbfEzoLiD77mRFpRrCdc8hVlFEPAMXuCPylP94=;
 b=QJuvRzf/IEHMy59HHD/h1um1r0tXbYBp3ksQsV0YawWdZo+tTvFkvnKXBSHQNrwUgSYgAZxWQ
 mz24Y9CqHXMAcsw5pVCup/mxicDYe8/XLf7zROyt3UVhmm2on+3qRp8
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6IaPCsMIKdFx
 WrKvsF5OgDQiR02rP+nEo3E189iGwBDJOQneZuny7a0NFiqVIrN2a3IhvJI5HBnWVFjIl6X9khs
 JkaXdfvBQvmbJz1fDCnkytiFiemgwK0=
X-Proofpoint-ORIG-GUID: VrzY93vviBU2XlmgMUxfKc-IQQVlnf-j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX9h0sRDPNsS1d
 Stk5qp4ymtrWJKa2qQVmaq+XGJbDZ3sW251tUP93c1eRhq17L7wNBTddLjDzpWY5T/lJw7H/wzl
 sWGsgUZu3M9yk38Bd3ZG1t9C/fvgXIkKjD/MmPfvp3Hc4NOU4oUgSPNCImKxcc1Lqa6HzUplSoC
 4sWvYMxeC+wp+gSI8MxvHmOMn4XmNl0i22yIH9IphlFo4rnwVONQgMJVAS0XFXSq7fZa5ndDKUy
 vExr6sIleYwB0yEdrQNnw2SQkDwejVgT7/0V7jE3nIbzF7Dt7rP5KhEbsclc2ri36mkV4hZxCnC
 1tJD9vgFiCsnNTKUwxVxr6Zj2mgs6ju24r7CkuBeNwNZga9XK9oUud+wo73P2RsmZjIS7yESOVl
 qbRjSIyuACqrCFc2qG5mJFlXUWTCvB+U/c6ejrVWGsYyzBA1wUlTbNIHsl8rbrP4ROm7vx4vSTU
 naJanfk9EFL3Nrs3rrQ==
X-Proofpoint-GUID: VrzY93vviBU2XlmgMUxfKc-IQQVlnf-j
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b153398 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=XF-lnnt9HBft7IcWizcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

The inactive vector test checks only PTRACE_GETREGSET. Add check for
PTRACE_SETREGSET when the tracee has not activated vector context.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 tools/testing/selftests/riscv/vector/validate_v_ptrace.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index 101c84143213..b1703094ff78 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -74,6 +74,13 @@ TEST(ptrace_v_not_enabled)
 		ASSERT_EQ(ENODATA, errno);
 		ASSERT_EQ(-1, ret);
 
+		/* V extension is not yet enabled; PTRACE_SETREGSET must also fail with ENODATA */
+
+		errno = 0;
+		ret = ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov);
+		ASSERT_EQ(ENODATA, errno);
+		ASSERT_EQ(-1, ret);
+
 		/* cleanup */
 		free(regset_data);
 		ASSERT_EQ(0, kill(pid, SIGKILL));

-- 
2.56.1

