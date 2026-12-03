Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267280;
	b=VD45fo2vOLmx5Zw1rCaF7ePiG4yhT+GyoQjn4pvmzaus9uV4+fvj36Bp5PmjJw4HLv+k
	 kuFos2xRWAIpUAHmP3EwvazCGffIjSBHUN2c1lZ0Aa5+Lk/R7fjI+OdqY9MeSOFEu6Cgk
	 3ASqEKchh4ngP5Ldf+FEqAUgfD0m57jPehEMdt054lXPsecE8FUTZsdpqX1Ldl41UDImH
	 c7JFQ1WRbjmRK+QU4GHSMiZLmphfQcWK/boDsKIO0GBBIEkdGA29g8oBA51XBGm2MTzt2
	 /J3ssrRBWPa6oSUiIzpDn0nZuuA4P1sx6kccGBPisXDgKkxlMKeEyB8o8DXR/n54M8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vkvekW0313x0Da4t57a0uvUhIeEN27yAhBT023/x4+w=;
	b=fLqnPjPF1221Hh/yIKcZPSZIaFeYMcIi/LeKaSO15zMLplm4ROc80EGuSTjwVu+a3nQv
	 o/6PM/XC1GxbCt8HWTbWMX0Qns1GduVfHob8xHKuDetEvQkf0owtUqAHSBle+dqP+E8pH
	 Eozszmv1xn1j5Ps1HlsqjHLS6vtlh1XVWrStdTcVJcQ6gbRnOZDzIZ+RPqX4nUAP3owxC
	 rcmKJxNVDyOkjY2Tx3/J8SPBeJdUlEsAJprj5efHEQRiD4B95CX3hUK2uBFEgdmmqp6zs
	 UJX+s2sMg+6TDg2CFf3+b8eac+7nf4BRS8DokK//yIeaBHNvv10iqiwVOmfU2PWVNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj4wxvOK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iA9V6zmF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1DE606A322
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 03:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fj4wxvOK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iA9V6zmF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336KRU3395256
	for <linux-kselftest@vger.kernel.org>; Thu, 3 Dec 2026 03:07:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vkvekW0313x0Da4t57a0uvUhIeEN27yAhBT023/x4+w=; b=Fj4wxvOKFp9e8tI2
	ykITachpTENevJdVY3hOGCl/JvZDKf5+HAd1pY/9LQuR7cKi9ZDwr/svLyrmf1Q3
	TwHd9tAhIBgEzxqfiPKvsoU3Aok+EK/nFJ/4G2J15YUnBaYk9YLGN5JrTwF6gX+1
	gyMh262Sv3U1Bgz9BavNRyJULwJ1ltu7ccpHajX4gNBpNrxF6zdxb48tvDgfSSbY
	QrSyoqp501ihx+PHNNFpplYYgppkazoKD+aLWg+6XpjQIwC1W83TjozL/TfpMgEY
	NrB0NOPaaIDK09Zjr8cnUMmfz/rE3TSWA9fDJ/EnRfab3PDZS+pXF8YhSovOPSEz
	yUYsGg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr72kas-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 03:07:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso447584a91.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 19:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796267277; x=1796872077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkvekW0313x0Da4t57a0uvUhIeEN27yAhBT023/x4+w=;
        b=iA9V6zmFexM5IsCOJuUM6rIyQShKXqODsn2hHACbyT5kd5WGXnu1Uj4JsSXAr4QSwp
         5vqYAR0yZJKGfGfGKhagrW5SNHWxxsqwW1TfreiwfLODQI38PrihvpuVjaOarAP4rYcP
         8TbSIi3EIgPi0hQjrH1FzSMv2g8l4zF6+xMZh7RtIb+y2XrisT8H0Mnh4UPnsylB4fRk
         1Gsht6I65l6FlPRfnHjy/c5pq1PSeR03wKBvpIwYv5yw6d5rHIf4580Cmuf4MerR6c+5
         VdOJzre+v61BU6XyWXz7SUMI7/92eky0fXVWyWgj8YPkhihNJju3GjGWnFyLHOGAksep
         6GYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267277; x=1796872077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkvekW0313x0Da4t57a0uvUhIeEN27yAhBT023/x4+w=;
        b=nwmXsPb2MhWtmlVWxijq2DauVvPdgbuWhEKHFS3POlfGFIzsGMsKbzAXNBnz1vjn8l
         iP30iAS7/2ZPLBXfZIERN5RVKOvL284aZfaO2eGlcGKlvOy2l7Byf1QJHnJv1F+VrPfO
         oWjs7rsjR2Ojo7EG/GAOmmIX5zIdSrwIcD9umwi8hdGOQCsw/ot8HJoPYg18A7p9pAoO
         bneTErXUSbbMczg/jGQ5LciWxlM/ZFHhpcjA0b1K+h0HhbnJWWgbWCuyfhaZrQLoMQUn
         ZtNDv7m2XMDQoCDGmAEc7RyLDry8fhA0eZ+6eegDhx3ytpEWdw36WDTYGiK+3ivktBeu
         rFmA==
X-Forwarded-Encrypted: i=1; AL+hErGV2g/cMkKYlITBIAhP+31O8e2m95ZkpuUNO69QpNBUAouV6nj+ZFP3/hCNzl/oaXs398lpoJXt1aFLmh/id4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CV4dtjKorGDKJfPuKEHWr7iqDwYGQldyEXOjdiif8Fwb49h1x
	XGGkdmv5chpNFVjn7zdZQGet+l299Fffy3xAS5sDt0GwiawXayW5bu5ISVYBLwfEnTkrISg7UV4
	AK8l6bBqLBxKHVAP9Xk4aQpq/ce6YoQutji4V/A6TtqBDYrxx+hU95ZyJFNxxBtwQVsQeke0=
X-Gm-Gg: AZFdTZckxscyrborduUc5FYjmG3PCP46MaLj+bUQGT3WSk8JkMfYKqd8AxHYb6JcnoV
	5tUDAz496Fq0l49litZBhY7Dr/lk6IQe1KXktrsj0v1jkSTmxNfy69uTFmtGEcYdIlL9FvJIkf/
	uR/Xz7FbnHWG6SVK4O1zsjnmk/t5K5gNQp+AH0FpmOnXF/HwAXpr+rpgaOPbE/JfMI061s9pMBH
	/f07kQP91TZj8SGr9f9KOEJMBHLQ1cx/mbbDeQSb1lCA2KCG90X5vwsVOz/nr1Bphb1DeNJCqJH
	VW0lYomwIdEkX8QkxRqq2eFSBKBYJwsgrAayo4A4Y1R7eP4IX5cIAwVbanUX50L7yY7r4hiosUt
	xkmsfp71k2njCnURcVoztyzanjoFOGrIhTSpHyc8ZeIIIZMIBaZ/NJQ6wGeI0Bu7MRRVxJ2YIok
	2rLqcdnKWyBn2xypAc1MEWlFSkn1CHSb3o4aMhu9VGMPg=
X-Received: by 2002:a17:90b:4b8b:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5cb696969mr460646a91.18.1796267277328;
        Wed, 02 Dec 2026 19:07:57 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5cb696969mr460488a91.18.1796267271202;
        Wed, 02 Dec 2026 19:07:51 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm1950532a91.15.2026.12.02.19.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:07:50 -0800 (PST)
Message-ID: <9fafe114-88e0-4101-82ee-07d25f9fc0ef@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:07:46 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests: cpufreq: Propagate do_test() exit status
To: =?UTF-8?Q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Shuah Khan <shuah@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org,
        linux-kselftest@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261202-kselftests-cpufreq-exit-status-v1-1-05e9c2a9a075@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261202-kselftests-cpufreq-exit-status-v1-1-05e9c2a9a075@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMSBTYWx0ZWRfX1A2ii9XAqCe3
 ihxU6ezzdPcOXbFXGSrd7SFp8GNOzrlmVmUxRKN6uQWmQnWFbrFKY1VgkrXxv0clXL1dDbuxEDD
 30S5865KOel8Gq2ERoIIKUsAAInY2YQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMSBTYWx0ZWRfX/QLnKLLkV5nx
 SlovKp2PM75XBfjTNE0sYJIw5fRnshl1rYeDrPlmSuFH+OOIQ9bDOzs1x37OiuIGfeWVM4iEAfp
 HbYMXRLse6BUYWGLU1ZikJPuVkOkFzn654k3yCbCVgokO8i6PC5vssQ1v7ZtJtphwpDRxIizJwL
 zbbwCh23Lxc8PY+Ma9n2cXpX5o06498x8X61EkXE4dJUuUrBuUdlP20L3yjw2tO1tVUiVo5eJXr
 MrWA8LAljKkSA8F4ZEUtVTmr/JMYyt995wNVdzGj2pQhu0ZxoIMhQqt7TV3HnApLhxCCo1iOKMb
 bsXzYetbLIcVS+ACFnJ1EAsH88YkxZWA9G+A8Q9t/o1iReprJVp+zXUpwju9s5/4m0P86M2Cn5C
 022s6pyU1t3VjLEKCBzak9PgJW7QAgw9/3dxAwel/hVVnCL67PFgTkdJZ4qTL3U/LkX84gXZDUw
 vvVqd5VPLQmOK+m1HXQ==
X-Proofpoint-ORIG-GUID: 6eFHczla87fd0WFHtYRAQugt0cMrSrTr
X-Proofpoint-GUID: 6eFHczla87fd0WFHtYRAQugt0cMrSrTr
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b10dd0e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=oLk3fUOuYHWJuiVI8KAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030011

Hi Loic,

Thanks a lot for the patch.

On 12/3/2026 4:59 AM, Loïc Minier wrote:
> main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
> time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
> has already been overwritten by the [ test, so the script exits 0.
> 
> As a result, when do_test() bails out, e.g. with "No cpu is managed by
> cpufreq core, exiting", the test is reported as passing:
> 
>    # Bail out!  No cpu is managed by cpufreq core, exiting
>    # # Totals: pass:0 fail:0 xfail:0 xpass:0 skip:0 error:0
>    ok 1 selftests: cpufreq: main.sh
> 
> This was hit on a Qualcomm Glymur laptop with CONFIG_CPU_FREQ=y but
> without CONFIG_ARM_SCMI_CPUFREQ, so no CPU had a cpufreq policy.
> 
> Save the pipeline status before testing it, so that the failure is
> reported:
> 
>    not ok 1 selftests: cpufreq: main.sh # exit=1
> 
> Fixes: c7e84706fd3b ("selftests: cpufreq: conform test to TAP")
> Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>

The fix looks correct to me.

However, I think the issue was introduced by commit 40d70d4d6097
("selftests: cpufreq: Write test output to stdout as well"). Commit
c7e84706fd3b ("selftests: cpufreq: conform test to TAP") attempted to
fix it by checking PIPESTATUS, but the fix did not work as intended.

So the Fixes tag should point to 40d70d4d6097 instead, right?

> ---
> Tested on a Qualcomm Glymur laptop without CONFIG_ARM_SCMI_CPUFREQ:
> the bail-out was reported as "ok 1" before this change and as "not
> ok 1 ... # exit=1" after it.
> ---
>   tools/testing/selftests/cpufreq/main.sh | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/cpufreq/main.sh b/tools/testing/selftests/cpufreq/main.sh
> index f12ff7416e41..03163cd7813e 100755
> --- a/tools/testing/selftests/cpufreq/main.sh
> +++ b/tools/testing/selftests/cpufreq/main.sh
> @@ -207,8 +207,9 @@ prerequisite
>   # Run requested functions
>   clear_dumps $OUTFILE
>   do_test | tee -a $OUTFILE.txt
> -if [ "${PIPESTATUS[0]}" -ne 0 ]; then
> -    exit ${PIPESTATUS[0]};
> +ret=${PIPESTATUS[0]}
> +if [ "$ret" -ne 0 ]; then
> +    exit "$ret"
>   fi
>   dmesg_dumps $OUTFILE
>   
> 
> ---
> base-commit: 0df89587a56e0f0392a9d5380334fb87ec4f2690
> change-id: 20261202-kselftests-cpufreq-exit-status-3759fb29842c
> 
> Best regards,
> --
> Loïc Minier <loic.minier@oss.qualcomm.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
