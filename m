Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395551;
	b=ElytTuFzLEJWAQNtzU140AdyTUJq5vUEHhCnr34v1iWLthXxOdvCNXUAzXf/nW/m6Rbw
	 cpLL1mMKD1H/F7SHT0/FeEYmFS/6ggPFIVM4EYIJb/kWNOrgm4a5qttaKfxCSMOsxUM6G
	 uBYu76+8s8LRAzOrkKJfXzXoKOXQ1H1rRFmiyt/6vQQneVKXm+pvBFzCBMdqIV/LyKaVg
	 K3c4I0P4lu9Lo6H8QgJv+WVw8ZWLCxy9iuuOB/GFMP3RypBYz0mJzQuLTvKbMwH9s+4Bn
	 hOXb6Cw6zhejfkwaO/yBi7kQ53NpUpGVH+9hcldGgnG+hNyKKYWIgQ8yZEYBvh9ay9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZAeVVCmuccBNvScL2KRDhaw1KcgbVC88vo3d8RdmBgo=;
	b=PbZvG+/VqDPTCf0gaWRYaFI621uP/GijQGJo7wrGFIY4piG5+IqGop6XJD0QWx2CFu+a
	 Y/Uq+28x7ejcwa41NKYDGPmzupO740BBKUGQa4BZpIjIoURwAmcQRdbRW6oIiTOIt79K5
	 JxnnydEvL76oNPNg8LMzfYLSYtLb/RQ/OyWkjDRDaboVXMBHNFXfLmyOnIGUGGQmUoyJE
	 d7Uc5NHNZiIMJdU3o+L9eCdd+3str3XKxDqQtlpZ122TLqUgIHPBD5s1b7kXu5CQHslHQ
	 6jdwnmWFpFxdaIhjUmIY68Ym/ufIU+MTh0R+vPBc7SLYMub+Au/fmP4EMP6aWDyeY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkdfz2rC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpX2Fgwl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43121606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 14:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43121606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkdfz2rC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cpX2Fgwl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQci23534196
	for <linux-kselftest@vger.kernel.org>; Fri, 4 Dec 2026 14:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZAeVVCmuccBNvScL2KRDha
	w1KcgbVC88vo3d8RdmBgo=; b=pkdfz2rCIyhv1X6tXucVPNeUARnA4hcaIhOv2N
	5ZihIL/toK/upbVFDYfbgIOE+T9TRNaWlYv67HFUlrfX8BCp6/nr4A1nykIj/v1H
	DmkvWzzy9V3YvqgjfMOeNjVWZy+Fzr6FneetSM7qIM9eyBNYI1s/3v6ZTSdHynWo
	O7JXlmBLatB8MxauXUg42yG/rdIWa0ypL3x6zmJxh94CdZNnTtbYXMDFuxtKSzmq
	RKRDI2klVbv6L869mSuG3n6+RVII8JAd7xQVT4VVhGOmosKHbyNK6qHav0cylW7e
	NYcfvfFt1BorOZoccgRw6y6Xzx6LfzH9FxidQPC0ZDxecRVw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uhny2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:45:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so103361185a.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 06:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395549; x=1797000349; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZAeVVCmuccBNvScL2KRDhaw1KcgbVC88vo3d8RdmBgo=;
        b=cpX2Fgwl4ImJCw4Vt+trAJtekPWdZncg3QsNs7JUzyoWIxhLEwC7Av4NSdpJDCVb55
         zBwAbVx6NOA/igJcOKsL1Sr94mqNjn8Ui6Zt3XE+OUAsiCuyM7Ma3D6wJ+EkC6NzP1CD
         YBlMkcvUHgLGgy6miE4AlY47Rw4GDH6uZRdOgBwJrNgO/VyNcihTLMUFQG6OKOOSB+r2
         YKMRd56QxebywAk1oGa5RPgWmqftPG6KB/E9m5BDh7mP2tJ2r2cZJbCG3G3MgSfQ4/08
         pMontriWEH3mRgyjDNix7NLsjZX20Uc3JGkTmC+ZS0un/Sbp5QijLEtbRJnhgckJpuUn
         3yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395549; x=1797000349;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZAeVVCmuccBNvScL2KRDhaw1KcgbVC88vo3d8RdmBgo=;
        b=rVEiw2QSqQhTjDw9/yhk6ZbcCTccPe7C/QQLR1iBWg95nP40+fkXVx6fwC0xaHbzR9
         tZHaVvr0AR10ZxqS0ToKrZkoKMw/EyxX5jJGXVmEmxh8qxwO+hnw+9wnW72oa7k0QY3S
         +wK4IHUuuNj5+6gBm2q+MBb4svaewuNSEmAsWhdmx2+JlwdemmrguOtcyVZoFeblKZTr
         7ra3egKPvr1wFqsROkD1co985iRqMzNwJafG23rck0ADroWTu6YSy0DsMEKCQlGWanfX
         Oy0EN8ABKWabEqWwlwzZ9PREdJGNaO/AxWtnMr58ERtFDExJs85KieiMNeUlbaxwuFWk
         M7Yg==
X-Forwarded-Encrypted: i=1; AL+hErGb9CWs5kFgtsNcDk1oKb4IMe8ZXzen4AQVtOCKiORei3e9uX4O4qBgWzT4CiKbf/RtNTymhDw8y2Jt+zYXuTM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tXbuQvRJw++Tiy6efouxerge+n772aF9KqGMvEhzt4ckCL/tV
	nusUtPJfswInAeZQa/Ne3UhlqnBS9IO/qqGw7lbDdDDUk6j6OTl0GS1fK69ZskTXg1vgn/+A7ai
	ehO/oZHsDRVxxUiJN2IEcKXZyv1Xtup3T//lWWz0GyLmV7XMwbUJFNB9L6XdP97V73Hv6ie0=
X-Gm-Gg: AZFdTZclKwaZFFF8xPm99UuetgusVRFj6xmok99QZteqYXcCkBkoO0iLQOHja7XqrWC
	GMs8h6e9yAxLrn37GIrEtiRIuN2KnJfIyy8gjnEzCozp+ZBeT0qZRAdT0zuineE+SzGuvzLVs6e
	1Hz8QeFdgQY0kjIL1BL4Qc/4Tka6LCMfDWBQeYBzUDiBe3znttv0RTGobuUVoodJqbOuMcJ5IgE
	BscDvuQZ8Za1g5MzTP40uoYlZ0RrsarwwR+WzhU0vOaVj14xdEEmkeYHb2kk4pg4BesJIgq+opq
	LoiKAqfRsJqnPa0kX7bLUdooBIbeH3IEzKGqEyd7Q9qC2cswoz5UCAjhfv9xUElcSDfL/mBc/jI
	UsD6+a1eD9boOiYex1Qa74SLu8sTj2lsdce8Fxe9wP4mrDlUeEegLo+GhftMhmU1sIyUtD2Usbq
	OU+g/DFf7HDFKAgXS6mOu6RXgNlnI5AfTE7CTYEnXWad6sT4CP3btHQJ+rhGKOgvlR+KwcOUc1J
	A8=
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr333905485a.61.1796395547711;
        Fri, 04 Dec 2026 06:45:47 -0800 (PST)
X-Received: by 2002:a05:620a:4385:b0:93f:2236:a61 with SMTP id af79cd13be357-94a82ddc571mr333893985a.61.1796395546886;
        Fri, 04 Dec 2026 06:45:46 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm258508865e9.11.2026.12.04.06.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:45:46 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 15:45:36 +0100
Subject: [PATCH v2] selftests: cpufreq: Propagate do_test() exit status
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBREr0K69hOoItaV9zAsSv2VKlDobwmGc
 HcLXsDNJC+ZvJmFETqDxK7JwhxOhoztI/BDwlQj+yeCeURmPOPnPAa8CVvtkTyBGoJ2OALOxgN
 56QPBsSyErrm4nLhiUTI41GbeB+7VjynUL1R+s26NxpC37rM/mPKt9/fYlEMOWYFCcSlkVhY3S
 5SOQbbKdl0ag1Xrun4BFCkQCeUAAAA=
X-Change-ID: 20261202-kselftests-cpufreq-exit-status-3759fb29842c
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Shuah Khan <shuah@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org,
        linux-kselftest@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2534;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=CPki7RGKYCe0S/8VbvqvHJOH5H7t8qera1ED2kNVN14=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrEtIYBd3zn4x1FJtTFCAVY/UImMKI0L2nj1L7P
 R47PswTriSJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCaxLSGAAKCRDxFAhMCGER
 EZoHD/0e+Kr2Re9sjvcaAPEqYR+l9zhdrKCbOAUVPtuh5GKUhin7xgxDawwkxgwoBK9y5nJrFY0
 FRSOhz1wFbo0OETA34F8IIaSV2jcrvXgTnugjc1n+2bVUPRD+Pv1SimkvvZL3j+2xpZ3rozVwlK
 fqcIGNB+UslPXr0EPq62gpI5grYeSmQJb+HkFyXKxGCw6iHGkA+aX/g8lQHO+67TaI2dpevSJiU
 UUNQt9T+NMvbGWm4Jbbx1WN3oT/03b/qRFM0OtR1lJ5FJ5n5bk5vkrPdGFsf2uZffUaoB0zyYPB
 vmRMdpxfTDIQLGkyaccUgE1QJoHiUFLwKooqHQyZgYnPk48Hf1hT0mBHw1lrZ5zazOoZx1X8gs1
 yGl6vEPGdU9qOltFyf55HJN3CuPePQcCr0Tl22ZjDh0pKYaqUwJNVEbSPenzClXZ4+oiEjv4e4t
 UEiQM4dpS0xgL4EOKjdMSHLRajrzsIqjYFmGK1PnWcSBCxQGQHQNalrMjKXg02LnoEtb+OvEI8S
 XJ/n3Aim0dlpPU50PMoZFHrrRCOijiDibGg2L9CsRMBLBcLv2ALa99rX6ZmEQ6ZnqsgNponVvTX
 NpioTqE0gpR8/FHq+gqrB+2xHubtd1P0voSMyy2qq31AYuFRTe4Uxf5Pi/76X0ax2iXGFH4pbsR
 ZR6TOsTbFzbEM/g==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-ORIG-GUID: zT-bGbUm9u2NbWSzhtyW8IBehyeEmIuA
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12d21e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=qHY3v7DV26pRIaW6CNYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXwQnXvt5i5536
 Vz2RbjZ9pOdsO8ZQmO+O34lWBvpdFV2YdVvPfGHkd3tUsRBAP1swf0QEAfR8HG6uLYMw+1TxsMZ
 vC+mwQmZ0QvOJqWCxI8K4iUfDipgsMGnfArMR53KGYdNAut7qwUfk6vvOs0yI21dkYCUiiD/j1H
 Ho65tb3OiWMMDZDSzzF8NBVqY+waCEYRgBhCd82sI3fV284MTW7bwXrqTei9+9k2RcJkVVRXH9S
 F2ZJudoDWxETEUbfp/ek3PYgDNI5zuZ++I30RKXdUVIDQG2XVZfav/03Gvnb3n/43OVf6rrfBS+
 ACwzm8JRT3F03uioVGjZ7b38iFKu0+mfK+dShuTazmiBhfygn7iMktFGFVKgWWeqre4oSz87VvN
 lWi732XZWZ1s9CdcSmWchuTnIHe+5ZGJdJGr9o9Q8Jz4oHRuq58p2FWA9c7wdVmf5uoPYN9vj1E
 8cUF23vzmcCtIe4ooBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX1r+VRR3E7QZS
 SQTKFZ42o2/wWv+p7gsZGd6LXWv7W0Ou+TPhDiC8E6WtlsJwa266KiRG0oeDslc3sw49KsH/6pD
 De6NdK9AGG0LwKmyvNCfyaCv9JtYUvw=
X-Proofpoint-GUID: zT-bGbUm9u2NbWSzhtyW8IBehyeEmIuA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058

main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
has already been overwritten by the [ test, so the script exits 0.

The exit status of do_test() has been lost since commit 40d70d4d6097
("selftests: cpufreq: Write test output to stdout as well") moved it
into a pipeline, so that its exit no longer terminates the script.
Commit c7e84706fd3b ("selftests: cpufreq: conform test to TAP") added
the PIPESTATUS check to propagate it, but the check never worked.

As a result, when do_test() bails out, e.g. with "No cpu is managed by
cpufreq core, exiting", the test is reported as passing:

  # Bail out!  No cpu is managed by cpufreq core, exiting
  # # Totals: pass:0 fail:0 xfail:0 xpass:0 skip:0 error:0
  ok 1 selftests: cpufreq: main.sh

This was hit on a Qualcomm Glymur laptop with CONFIG_CPU_FREQ=y but
without CONFIG_ARM_SCMI_CPUFREQ, so no CPU had a cpufreq policy.

Save the pipeline status before testing it, so that the failure is
reported:

  not ok 1 selftests: cpufreq: main.sh # exit=1

Fixes: 40d70d4d6097 ("selftests: cpufreq: Write test output to stdout as well")
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
Tested on a Qualcomm Glymur laptop without CONFIG_ARM_SCMI_CPUFREQ:
the bail-out was reported as "ok 1" before this change and as "not
ok 1 ... # exit=1" after it.
---
Changes in v2:
- Point Fixes: at 40d70d4d6097, which introduced the issue, and explain
  that c7e84706fd3b's PIPESTATUS check never worked (Zhongqiu Han)
- Link to v1: https://patch.msgid.link/20261202-kselftests-cpufreq-exit-status-v1-1-05e9c2a9a075@oss.qualcomm.com
---
 tools/testing/selftests/cpufreq/main.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cpufreq/main.sh b/tools/testing/selftests/cpufreq/main.sh
index f12ff7416e41..03163cd7813e 100755
--- a/tools/testing/selftests/cpufreq/main.sh
+++ b/tools/testing/selftests/cpufreq/main.sh
@@ -207,8 +207,9 @@ prerequisite
 # Run requested functions
 clear_dumps $OUTFILE
 do_test | tee -a $OUTFILE.txt
-if [ "${PIPESTATUS[0]}" -ne 0 ]; then
-    exit ${PIPESTATUS[0]};
+ret=${PIPESTATUS[0]}
+if [ "$ret" -ne 0 ]; then
+    exit "$ret"
 fi
 dmesg_dumps $OUTFILE
 

---
base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
change-id: 20261202-kselftests-cpufreq-exit-status-3759fb29842c

Best regards,
--  
Loïc Minier <loic.minier@oss.qualcomm.com>

