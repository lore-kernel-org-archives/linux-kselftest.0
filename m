Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643744;
	b=HaENi5PzS34xPLROOAWmASLOtTee++cHPxlHvGZBdZJn3WsKjyIgnIBh8qBBjmZIq6JQ
	 XXXaB2yrOxiW3SzjoTYJoQEVRK5vR8dLwO/ckc+2UaAIZ9GgaZbRsYhlxo3FBAaKX0c4M
	 7ux1FY2ohOMncwhstUVIMqEOiV97vGi0QPrT3xiIGOEkdOD7TlbmeSJF3gK3XkEiEn2KK
	 byGe+ZEXCmqrSrcyyulohOGYgb5JG7W8+JhoSR5Em/Ht6+hcv+HeSCZNz8aGXRtHb3uEV
	 pxBQB3uHQKrQi3Or6BTUux3RuKtlgOFVtWz7DzJvOWm9A1tooS2c8Ip73Z2zPJGPpow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
	b=lwJnpgxECpFfpofSn4HwvGu64jCh7+fplSkX2KevSmVi40TdZYiiF+cqspuOk6p1JiiV
	 1CytEtQa1Bl26VTImoqi158sMZtdo4hDKJ62uF7Tt1B5xNVqlesMH5onh/fOKrydZG7wf
	 VE6cl3nMLgcn0MhkD4DqUD0VBjy0ZyWtP3INomk9KOucXzpLZ+9Rcr6Tl2+T8YPZDLK1u
	 n/kREBrYfdNxtwctFg9eoiw45Ctm6evMthWPKIr+OHjQxYMhWbx605kkYv9a3MIdVT4Tz
	 dAa7KVbPYKDcIeC16Qzp3/Tk7YYBNGRxMCUyYFX8G2Ogf/IpxZb+/ShY7wMP2FCfrCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ixQQi/C+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwfWGhH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26AC0606A31F
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 11:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26AC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixQQi/C+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwfWGhH6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7I2840441
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 11:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=; b=ixQQi/C+iWfEVb/S
	56eaA9cAIvB7htFjoedkwApF8ectWgJjuoFNLclcUtYW8XH15kD9WKKbyJ3aiwHr
	Fdzho4F4Z+5VGCbRid/SbxXWOtyfIv5x+N9QbdfDF3Uu0grsoxhwomC1OB4LEAjr
	PKXoTQomwe7UPJUhyAwiItDXi6yL4IJ2bwLJXkgsEwHXLnq020nToEWBcwU29w1a
	cT7tItbxCe+jHkbZn9q2Jezd2pFrXtec54S4W/eCiMhW3ZklzXVDRCcbMRl2T7Vm
	a9QkjBV5IqugE0lkxAZqhg1ydo0tdHEAg/njIo6Ou/TGrNZacMC1WeY4jw9mDdSk
	Z0wUAg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hamy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:42:22 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2e7fa9fbbso2034734137.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 03:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643742; x=1797248542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
        b=kwfWGhH6xDPBXQnv1hQd8TsE6mrsXoCUSP03C4llKn/Nda1u2dZRMIQL8RJSr79/6W
         /IlM3lTvlkYks4aPNLLz1FVJkvYrlGRGqj3hzZwWcd5fTWYyv1RX1FLPofLRP6OuOA7k
         ghU89z7IJdvoFszVF6XbEskND4OdZ/O62f+5WGoYolyJ9BLR9Q4iMEHLpS/hdDxlKg+3
         ZG4Wr3gMwVMMMyLocWbSJrypCO3mVBjZe2V42YnmPqgVdKGwkDvRrDY71k2FvWtBA9x5
         +YH4SHBPIwW9+XANTJieK6D9i2Lj14RrnJCAGxWZLB7iS3uv6M5H3G1/cAAawDR8RawF
         QwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643742; x=1797248542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD9VPCSxPzLpjzY+T56TSed1m6V4LvYvKBuwViDDT+w=;
        b=reW7j8nKI5eNWDgA8vDL0w1tFbPB0qO9kgpDQvI63J5haml9k1JjSOqrkiq7nQLvBz
         1O8Mo/XQleru0LmrEnAUEAaYNH5fIVPkM9cdmYCxCy4UUoFCqNqXGtqnm+P2+E7xj0bU
         Mruhb7SCpGNtiWoeBuG9akc28/lHz9OkT4NPjoZSMqsRBHY8TGlVuLkqOtMkTaHCnoic
         cFvGF84RbiDnt7LBET1EKztLDilDuI+fjrBmAEu+xGqpBvXkaSlGRISqYQqf6s/mwDCC
         tJqV2dzAijMydGXQereCrxcTc8YYXtHZ5vnXHGRG39ETqPBPw0cAyZOOarH6oDk6xMiB
         62hA==
X-Forwarded-Encrypted: i=1; AL+hErHD2W1EPZTlmTJLFG5WFffyVLD4p/jE0sZ3QZP1EHP1+IM7737yNgkYJBRLRiGVfU5PNNOEM1VIvf/y/QHtKEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpC2s8NRBF6wU9AYvV7tPTv0HuXV4WUHFSnDFUqKt5Pm9XOcG
	4cbr5ahMg7Bdyr93X1RwQPvte1hi97eZXRcrK9Ieg4eJsBTgwjMrW/i88tfBtrFONVtM7RI4F+x
	s4JX/kN9KWeM5ZHH1XpljMXkPlTY4KijFwA3QFch+HsvVr1rnvBdFs9Zf1a/znti3ydzohuk=
X-Gm-Gg: AZFdTZcqigVc2lSOjpu2ZRxOsihXpeKBPjqYXFns0kWKp9otx4PRPey2U75DPTflkY3
	TML4WHhN5ztbpgF/iHQ7+yvOFLKDmSKXHmFD6u3YpKTjKN4am4xBeBbmvzU6U3EcQ4/0PZbHi3W
	h/KGAYh88TOFYZ2Ek4mpnV79tR8WFxxOnZnMntaQ7Pgu9OZ6Axs8Cz26YINTESCNFWflhMkC2qi
	/khGtKd0QOT/I0LCnio7HC+gUwjLS2yulrwR59UcrR6d9IRl7cw6sPmZmVjYXzF6Y2XGDUcPygT
	XFz5o266MFqPJzIG6LcfdKdrT1AxggKbBVZ0S61ZrAfM3gCz5UuOpsXn/CTk3hC8FD1eaA7dB//
	JpUY2nn61l5Rf2K7OPvCDXSTtZY3I1Q/vCfiX2xINUI5W1bm8Saag4CQ4gwWh+6ml5Kt2bFDbvF
	+Vcw72CYK4M8AO5UWejRo2UD9waftVK9WI/kTsWFyvzF9mBqDKhAIIlUebPCBA+w==
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr6757729137.45.1796643742171;
        Mon, 07 Dec 2026 03:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:84d1:b0:7b4:9eba:69dd with SMTP id ada2fe7eead31-7dad6b641fdmr6757717137.45.1796643741720;
        Mon, 07 Dec 2026 03:42:21 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm22522715f8f.28.2026.12.07.03.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:20 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Lin Tzu Yang <rongh7426@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bamvor Jian Zhang <bamv2005@gmail.com>,
        Jonathan Corbet <corbet@lwn.net>, linux-gpio@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] gpio: virtuser: add a selftest
Date: Mon,  7 Dec 2026 12:42:19 +0100
Message-ID: <179664373652.62083.3240730755580026691.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX9zGVFyub1/oP
 9RjvyRK4A1no4desvpjIo09aw5kCuUvYdKX5sthUs4PhuBcZJ67QC1t6pyZonPGDw1dpY4vFPNl
 ZOaqRAEHpotMOHAEbkHpQ+nlBIXO4aHHYZXZINbllaHUuZGfkf8K2pn3f37vdCIB/LXVHV3ATzy
 bU2HygU65KWL0snVRMWXvtoBv+7atEF5RexHXVss6r4wmVlTGHqKTtHu62w+pf7G9WEM6jRCWXo
 vzrrbl/5a+20O6GupT9Fk7hxR3nn2sXuzVr+4OwX+zyfTKFA2Byox4+ueb8uD+gRCIKaODvMOrU
 ozhhIB6JB4mTPC1++5Giz+VT9TAeW5vaFl2UYE+VBQboUidxXhcfuIKnjlYjtulldUhfUhXWRoS
 ndkInKsy04X7sR1mH+7fjAVnssAo3HaqGI24KLdYZ8X1F0CxqXE26bGbKuMG9BVnnJJ59ttlWHZ
 1inUb+ejKKSoeMnLC5g==
X-Proofpoint-ORIG-GUID: zRplJlBVuj2PzQ8Vds8mExfNauccqBOc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX2zzgBJzdZjQc
 2+gaAy5C6RPXisroiXaAAJPr2e5LRISkLCgxIdUU0H7/8mEPVTBFtBfF7GonWGZX7bP/XQ29XP+
 bSFoEdZUZd6fFjkgGIAW6L9MB4xu7G8=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b169b9e cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SGp9OhRWwx7w_kg9oLgA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: zRplJlBVuj2PzQ8Vds8mExfNauccqBOc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036


On Tue, 01 Dec 2026 22:27:01 +0800, Lin Tzu Yang wrote:
> gpio-virtuser has no selftest yet, while gpio-sim and gpio-aggregator
> do. Patch 2 adds one, driving the consumer against a gpio-sim chip.
> Writing it turned up a documentation mismatch, fixed in patch 1, and
> two driver bugs, fixed separately against gpio/for-current:
> 
> - "gpio: virtuser: fix one-byte overflow in lookup entry key show"
>   (20261201024151.872725-1-rongh7426@gmail.com, sent earlier today):
>   test 2.3 reads back a 4095-byte key. Without that fix the read
>   still returns the right bytes, but KASAN reports the overflow.
> - "gpio: virtuser: report the right dev_name before the device is
>   live" (sent just before this series): without it, test 1.1 fails
>   with "dev_name changed when the consumer was enabled".
> 
> [...]

Applied, thanks!

[2/2] selftests: gpio: add a test for gpio-virtuser
      https://git.kernel.org/brgl/c/f3c951d7e36ee62feb2f386916f2f7e1161d97ee

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
