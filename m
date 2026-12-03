Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305344;
	b=FyLhSn6G4r2ceAJAjWM6mn9KYrCUXjBgqisR506BQqIL9bh1H4oQSaDqdlQUdC7Eqa+C
	 gNMDhK36BD98uCbH+PXc4STm1EIUEF8it0LzTzhSSU9Ja2+cyHaM4LqZXtq/9q4+Kzlvr
	 W+IX1ENoZy3LmF1j5QvhUJTSM8qrRtg66qA5pd0fluqzBUs6VgzsB5mh1AbGLGXlB64QQ
	 LS2XpcJvby9JCAD1cFQqn3nM1mqd4INSfXuDsrOLP7OyGjJIIy4hBWS0Q9iqhB1beODmC
	 f4UTt8bVzQov5AV7VLe5y7wfvEfKsGfj/d6kXb9/HkZFYkNOCN09RVJAIfUuwtGjMSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pfBJ4KFl57htns0EzJSWbjazxVRlTPQY9Mwy4bGOSjY=;
	b=oQmwiAMWvgizX1/lQqWOCcwVEFAh+JoVAJU+Jo0rb8LRSqY3JI8FTBHj/a3+byM0CGjc
	 FP33oqdW5IuChwVo82fD9nBxdKTP4vOQCd2OJRXQOkv2a+BMusycbvPIrR0baeHdmg6ZY
	 RWclD3rZNNkQqR77UMQ9o7zKYiAyGUImz4nxZqhSUETOWjb4JDuDdZMD8OG7U6uSDUUkz
	 hTNOnmb7dHbNgmHKBiyQPlZgK1dbIGsJvFzQmLp2A3j9RAEtj5qRmgYXLHrvrqDcLIXRI
	 XZCUm6LD2S3abtSH/VEw+bh+68xJEos0TshJrZgyhoxRueIhsk6208MWy4fOf/KPZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pl+yiNKR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BeT1r0ko;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2592606A337
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 13:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2592606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pl+yiNKR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BeT1r0ko
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGQXu757035
	for <linux-kselftest@vger.kernel.org>; Thu, 3 Dec 2026 13:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pfBJ4KFl57htns0EzJSWbjazxVRlTPQY9Mwy4bGOSjY=; b=pl+yiNKR8QYoz8DM
	2g3qA3n7F1A9PqYCg6POX4H4geMsxcCdXzVKYkmd9ChYKrEQE7YP6bk/gAIlPfOi
	r5eyc2yKzv0JDr+VNuyZF+XAoHe+YeJR6afwp8qSQafRtT4q5dcZae9tLC7mzPjS
	xAWnbfJ6b8E9pbPP9YRgO6mMGLKuXjnxHxptUz5ZrQN6lrj4eeEUXCev699BFHQR
	ij3MXfrU0cxV+2MvqjdBpf6aS2e3xjNqzHuyxwSPCpU7fbSy8+/NbDXgVtVvjOH5
	j6+cY0Mq2PBrEXvD8sPk//RXM1es9B+EuW8VUmRp17k9Lbnq9Auae8TkhTNW2SeS
	rxj+SA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhwd7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 13:42:23 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c7a903a1so6859222137.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 05:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305342; x=1796910142; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfBJ4KFl57htns0EzJSWbjazxVRlTPQY9Mwy4bGOSjY=;
        b=BeT1r0kouytWSsIgyY5W+jwjTUphh1DhkDi6+03Ak087JFNiA3oUuFh4mmN7z2xPJz
         azqPGhO55XrMBVdZh+E4FiQOFidFAbf5WGgEMZBLU7aJkG5/cjs65JWhrARMpTIHfoTP
         z9uE93nxCc4qpbwH470Axh7RwL5UMG0qXnhKP9b6BqZHtwGZcD+9L5OFQBrbnswFMrdH
         EvdDZswPEFKJGKm/mbZbIF01Xo2AG3H8punTRGoglTY0DsylXvXIOj1i8F/1w67rNX6F
         gmYYPMYn8fYDMEHePfC1smAZhuYlo7UhcdPC8cNfvKkc8r1JHW6tgqZkSBxzpnziZSq9
         9mrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305342; x=1796910142;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pfBJ4KFl57htns0EzJSWbjazxVRlTPQY9Mwy4bGOSjY=;
        b=QhCoa6rN05WXfSA9o4/LUa2zRMtpWnaYe42YWi+w9pTsO8tv0hqiPxptVXy5VLVCqO
         bh8W2WCk9/ueQznv3uU8N0cFLPZmz3Qfnt8GryDIJ0Y+ioQe/axqlLFpYxpTMZFiehiF
         //xR2N5EXXzkNPlvdVV/KQHyVtBg3+kP590lY8N6d3TyXvEFE+0sgvugCwLkXWDlC638
         WuWtGOgAwQ5K1flRfBkJAkzm/3b16XykGuT2onZqrbiZf4sSyeYrohZhc5DlF5xn44kV
         DDrUq4RniOFkyyigpKzW+9jbGlJnIKf9DYR1ebKkREnGEYif5WEhzaYMZHMVqCwplYek
         Ue5w==
X-Forwarded-Encrypted: i=1; AL+hErGtMSnBAFpkO+RwuJ3B9bcf4nL+13DW0De/AZRHZc3Gdmm4CCVvqsIXL3MAAaaAaWt1kxRcK4Zeftob9KtyhEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YNG2nSO9Ymbk9/jbqx5N5b7EMlhq2HW1vqU5mgdxz92SrZcKd
	NAD7VGq8arRx4Qu/tDuYvQ6qq0udyQzSEABH5bcyWyk/rB/KK1/I22OyDrudwkX915gBEUES+o0
	gXxx7ROITNmSTcoV+2nP+evBZZh2D/yfOcEGr1g5s9yvjCXQkQNowgW1gF2ZZpXbSZbt/CmU=
X-Gm-Gg: AZFdTZd9NWmYby7Ui+jaYtybYAoWGA4jOSUYkJCGmJbXMllUyhAtLVbW/vAvteled6P
	dn7nAQ3uCTUubhKBpIGZ1Qw5OlhU3HklzHrSgm6Crn+a4hnrhvweOmypuMqrxM+xxU7JiEdLAIN
	fNGRpF/MnYvrFBQ9NbOpGB6JAaoSWinV8qsUj2f1l6B/LqbEGLLAKi1D1ibSdiMUqPo/VThXXFl
	sAKYJhlaIJ/dXr0UuZBhQ+ZRYWltd5Cts8LLHRqJy3S20HCRbNfvCFwjI/Xvct3bsc+IyDolOyt
	eJS6FM2mdlXwBwHU+iyZoFuA/v3dS/HMx3K5N6OoHRAa5FqErFAjndP7oqma+mkUP/mr65IR+6E
	NSrZmOp9C/a4mXXi85ArMfdntBPTLHY170YhxpJhUFPPbqScmCMo5HdrnckMxMrcxEVBbK2oS6t
	2QfxvXiWzqCu65VMuK6yIy0mpL89EfVVOecYWlK4hXxc8vlVKaOQvTYvsegByAhGPV1bI=
X-Received: by 2002:a05:6102:26d5:b0:7d2:d9f8:21cf with SMTP id ada2fe7eead31-7d7396291bemr28478627137.29.1796305341941;
        Thu, 03 Dec 2026 05:42:21 -0800 (PST)
X-Received: by 2002:a05:6102:26d5:b0:7d2:d9f8:21cf with SMTP id ada2fe7eead31-7d7396291bemr28478612137.29.1796305341530;
        Thu, 03 Dec 2026 05:42:21 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm79904912f8f.26.2026.12.03.05.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:42:20 -0800 (PST)
Date: Thu, 3 Dec 2026 14:42:19 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Shuah Khan <shuah@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org,
        linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: cpufreq: Propagate do_test() exit status
Message-ID: <axFxu1Fg6ew9tdZI@tern>
References: <20261202-kselftests-cpufreq-exit-status-v1-1-05e9c2a9a075@oss.qualcomm.com>
 <9fafe114-88e0-4101-82ee-07d25f9fc0ef@oss.qualcomm.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <9fafe114-88e0-4101-82ee-07d25f9fc0ef@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX1SR0oR5qhvob
 qK0TGD+phfJbc/4zc7dom57eJV4XO+2Ha65UwgE4/0NCPpSMLR92maNa0LKFCVYz7OkSWsrN2c9
 SdEvgpAGQ14Atn5TvnviyPpqQnCq4rKWyFU6Mw06H3oI4SN+k9+kU58lN6ldGeFTT8eDmB7jPJp
 qImx09kPKlv9PTEliCMZZcAkmr/UrKCWOXiZb9jKTZxQZu0HK8spEs/2msEZ4pGMcRWp3f+1PW7
 WqZdFomwyk0CR5wk0s/Bahc3nkPYgbvaT1AOzmKHEw47TXjcQN2zO3xBneHUUPXR25gEedAnl9p
 ZG2lUo0+LlBMzVo8DYQ0HyyY1emZjEonq9hVJwWejVFE1HQPkkFKwQES1xqpAaOEUS2pjyZF+zY
 3HPQjmvOV86UAUnW9btsdKsmn/Qv1xUxaiHxogmBUbb/WBJXR6kuGlOcxJGHeoe9spbDHswSKuJ
 zY3GL2gsgIx4rFSF54w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXwWtwu2Layppy
 CeZL9ZTu4IlWVSxMeBC9S25TkGlcPU0UJ5UL/dPEwgZTQZrKrpABHL8ufOsDLUZPRK8FbhZdIC9
 8rxTGiflMFtAHLzx3weqGdU0IPd4KK4=
X-Proofpoint-GUID: zJ7eCL8YYp2wV8-yRNv5BTddowWFcPA5
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1171bf cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=ZVr1jk50GgeyWgKTXgEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: zJ7eCL8YYp2wV8-yRNv5BTddowWFcPA5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

Hi Zhongqiu,

and thanks for the quick review!

On Thu, Dec 03, 2026 at 11:07:46AM +0800, Zhongqiu Han wrote:
> On 12/3/2026 4:59 AM, Loïc Minier wrote:
[...]
> > Fixes: c7e84706fd3b ("selftests: cpufreq: conform test to TAP")
> 
> The fix looks correct to me.
> 
> However, I think the issue was introduced by commit 40d70d4d6097
> ("selftests: cpufreq: Write test output to stdout as well"). Commit
> c7e84706fd3b ("selftests: cpufreq: conform test to TAP") attempted to
> fix it by checking PIPESTATUS, but the fix did not work as intended.
> 
> So the Fixes tag should point to 40d70d4d6097 instead, right?

You're right: before 40d70d4d6097, do_test ran in the main shell, so its
"exit 2" terminated main.sh with that status. Running it in a pipeline
moved it to a subshell, and the status has been lost since. c7e84706fd3b
tried to propagate it, but the check never worked.

I'll wait another day or two and then I'll send a v2 with the Fixes tag
pointing to 40d70d4d6097.

Best
- Loïc
