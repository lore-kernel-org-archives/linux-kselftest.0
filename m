Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657171;
	b=JQEmXJugsEcKfvmHVwIb7F6gNUAfbtUs3dELM9z588bHiGChiprZZnhOyXx2dm5SsIWI
	 mtDcAq+NmctIyj4Lloqmf/TbcNjgnFNgMUwIqjmiIR+skzdKzwMjPP1kV6Ye2uOlti1e4
	 lir+lEby66IBpsa9mJI1aKZCd+Taq0jFgXmsoU1Gym/EHRIQ6omqEiIYnfhGLn/Zcmrz9
	 GBpngGUm21cs9joGxT/y/cpPEt49PXLc3A051vFukgi4twa6fwaReFY3k6bOsrswW4nzf
	 LamM+LzHl0Lg1nMA5+vO54LnYi0hZ/DlZxoPUya3sWn7yT0qdSq5cw2j6ocJU6ScS0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
	b=oxzTdD4BW2ERfcPPI+dZ2eeNfe+oZeI2m15XdHVNmKiu1w60E2H9/v2V5/shJSOVXTQK
	 oFwiT7gErOgx+2vsMmkccp2cgq4io3KRWnb+kKXNUkN0F5hazIPSIvZ8y7CtGCNJYe6m/
	 H5Behyw87CjrLdH8/QzfOwWIEkQZSg7L6sq5ufOUaSDivND3nQZmGz32Z3bCVINVBV1O+
	 UHe9gwz3H8uVxYpRJhobOOxB5BSWGeQBQxbXRu03Pdu6D1NVJhSkJDXWQEeLSBjMD1XSx
	 6uF36L/r7SnMpk1+fP+gj8azibLEbfzp+EoLMSJ0f9weSWVbHOkTUuyN9QwApnxZ1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8N+nxKm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ay0ee4oJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C150606A33F
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 15:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C150606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8N+nxKm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ay0ee4oJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjOhV3090591
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 15:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=; b=R8N+nxKm3SafXO4K
	8029WYlxVL+Pae5791LKUqrIVxpXYS4rbI92HLxVsun5yW6F0Oh01N/XJ0E1oH+w
	Kz5wY1m/3p4+HZtktfM+ShGaWuQdFQgMR3sktksru31ipwnKIaMDRVZ44yCy/Sdi
	g7Z9AlaXhEbgeiB85P/5Z8jewZ3wqCEPKLqDfbWimxk8EpS26dn2lEM8I1XTHt/O
	76p4LQpf0G4e/pDjy1ICjfm9YyoIyI/tLTtkIyVW7H+lHDQGTPDvDHoWSIE1ZEu/
	VzXqQQ0HeyDZYQqo8gGIysDRjQWsSabKg0hB4U61lWM/vAiJmClTa+fpRMJbq8Yy
	uFlnew==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayh4qb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 15:26:07 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bb1a7b0e52so2554553b3a.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 07:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657167; x=1797261967; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
        b=ay0ee4oJf38qa38FqdkyvVQudoJgocDqKx1KGQJSwke9rposP62BwdIdPKzZGy4O92
         r5UY35389qcLxffHhdxgmxPlA7D38gw1jRAHzsOSxJIulfFYRP6v4dxdcYIxHbsH3Tfj
         cqTAsgHkUj1FzjJ4bqLGWR5k2IHAIIpZGNKHWkgGCMuHhD4xXGtB/CoV92zRBS7sFwmA
         SuLR35pAMfL5ZoNxjyVgFVF6UBPRnCsiiAYfmCV7wTZKymtnbQAkB2ePAeCqYduP+fXN
         tGbRNy6GMDNl+Os1cdgr0vPUpF5bITaP7/5jmgom4x66hrpDq9thJFFjEJQhOxGv+S8L
         ybEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657167; x=1797261967;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLRFLMxreMAVYyQODDrKOdf492WO/VNv4nZTAyhIW48=;
        b=dzrw6/HpdcS0ou4W86jTizyHISIQp6d2kT49q2CZ/c3Ntj865YnQ+kt2XHT7DMObZT
         W6F6OPJlyw+rhTCZPS2gke9YUW+n/pSc1IPiUKdEe07A453D+93J37hZshvbuHYT4i90
         BK7BDshcm9ZgQMTiMuJckS4aFhouU50bJxzdkqdi8nrvngnH1ObIAgd60MjK4eHLO6CY
         HiF7gjB+/9q7c/t2u1VmObzIpDA0iEzH5tRbAzk4Vo8oUgDA6XHuZ6riv8GVRsHJYY81
         3QEtMaLmdi10iGsx1Pgw/8xt+F+2nJTRTnI34luVX2hWIYGejRb1bZxY4nexyAK3wU6n
         iI4w==
X-Forwarded-Encrypted: i=1; AL+hErGIcroeK4P07kbsCxMlFz5JWs2eNuRpoQ411laSPT6qa8aETaq+vAdYorEvPJ7EW+LDmWTcr1eJR4txHUyvI08=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ki8YbNSurZ7MytRw1sqDGu1OqpmArrBqEF42PjvcGI8VGUbss
	3lsyINdc414CuDB+1g6mYXm6kTJpFhDDELXOQuoD6HJ0GFqscVEnOntlGgdzS9vLranTCW32MVD
	MOly7MrmSJX4d7FG9ioAd3ZjYY+aAJ8dE2N/g+5RopI4tRyL41/g+hg4FS1hb0R+SZEjHkeU=
X-Gm-Gg: AZFdTZde/dI+/q3sEQyofel93eHxj6H5LIwJhon6imSRLtr5pRtx4wLOC66OxW+x3WU
	XetJc7SFjk+4nvGaG7ZsbRRtu+ILj4K5jNix3o/GYa5cOAsgwIZBzHyOVkbpSl1clB6sfowmh9N
	x0f/oTw9EyyqiC0vlLeE1TLGvnZ3GeaNf7vUgikp3g0BBukxDzgY/cxNBDte7z64aE7v44+GWbB
	GyW6L1zajC1wzE+USPWeRjYvhrQuSpkKwXWyBRcEz/w6YXC/2BynOnefrZaTaqxiUTjEqAk9wlf
	50/pw6fgLtNJfy6yEdxFwwu/IFn8rnNWMhLkk+m4cHUSWRTOJMlrw6abeD6pYDgqcNWYGzNBMCx
	0B8M0kf8OtgjXBaAwKadfH3vYSB2bjnTVPc0dcRIJCIxITg8WFTv9YQ==
X-Received: by 2002:a05:6a00:4386:b0:8e0:9410:438d with SMTP id d2e1a72fcca58-8e0941046dcmr4778977b3a.0.1796657166893;
        Mon, 07 Dec 2026 07:26:06 -0800 (PST)
X-Received: by 2002:a05:6a00:4386:b0:8e0:9410:438d with SMTP id d2e1a72fcca58-8e0941046dcmr4778937b3a.0.1796657166302;
        Mon, 07 Dec 2026 07:26:06 -0800 (PST)
Received: from localhost ([104.234.142.172])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fdd0csm6162432b3a.20.2026.12.07.07.26.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:26:05 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 23:25:51 +0800
Message-Id: <DNELT146JJU6.3U5AAYZVQK4QM@oss.qualcomm.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Paul Walmsley" <pjw@kernel.org>,
        "Palmer Dabbelt" <palmer@dabbelt.com>,
        "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
        "Sergey Matyukevich"
 <geomatsi@gmail.com>,
        <linux-kselftest@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] selftests: riscv: expand vector ptrace coverage
From: "Ze Huang" <ze.huang@oss.qualcomm.com>
To: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>,
        "Ze
 Huang" <ze.huang@oss.qualcomm.com>
X-Mailer: aerc 0.22.1.r2.gd81c772c
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com> <20261207141706.415962-1-frederic.mahe@cirad.fr>
In-Reply-To: <20261207141706.415962-1-frederic.mahe@cirad.fr>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX7sM/BbAcYRtP
 k6iehxrsdM4f37lXKwTN3xn6l617Q0lQUxBCodnCfCUUELPqJN7DP8Tavg3qWuNZ8gpWmHmJ6wr
 9yfbLurC6VNav7vI3Wm5TJjMHRkXiSxhbxSnfiziR6XfLtps6KWtaJvs/PkeNK8WOK9EF+5UBjG
 P8W8Q1ot6XNkX5ZuowTxUdY2it7/A7zGVwLb0uoZpoEGbkHlW2VPvTVK4yYnEdFUAizCD4sI1Sw
 RbAg/dPlbAKXvabR6Dr0eRgisHn17nql3neAvUaIqNwMjCrcBIxFjgboN/0hhz7qAWTtxWz7DI1
 OaKnsk+Eh5v+fQMCtcJ3jkHYG1bU2wsG/JZWn/nUOBn4H29wN2YHTfsxE2m8HyCr8tbmaO79gdl
 Xz3uUL3KVJslSeIiXqXJKBMUZ/pyf+LZQfSgCDMReHO/sxP6YLW60uGE1tDcThSthzy234bZbxO
 VAtYn97ScmTw2Q2djaQ==
X-Proofpoint-GUID: GMT6Q1WsquF5rR8IyiGjVjWEuCY0zS01
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXwrqW/pDgIEYR
 l/C73saUVFaa81h2i7TlXT316idw2oy76gRZBcjbLA+ztp7mqHn5+p0Tcf6RnCAY5KlqOInjiKR
 GIaVEutAjf1m6g6BQmevt40cOIlmhOE=
X-Proofpoint-ORIG-GUID: GMT6Q1WsquF5rR8IyiGjVjWEuCY0zS01
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16d010 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZcjywweaKgzlhx7i7WRuEQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=youbC0imLoITvE30XYIA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

On Mon Dec 7, 2026 at 10:17 PM CST, Fr=C3=A9d=C3=A9ric Mah=C3=A9 wrote:
> Hi Ze,

Thanks for testing, Fr=C3=A9d=C3=A9ric.

>
> Tested on a Banana Pi BPI-F3 (SpacemiT K1, VLEN 256), v7.4-rc6:
> validate_v_ptrace pass 14, skip 6, fail 0.

The six skips are expected. Four cases are specific to XTheadVector,
and the other two are skipped because VLEN is 256 bits:

	v_csr_invalid.int_lmul1 requires VLEN <=3D 16 bits, and
	v_csr_invalid.vl1       requires VLEN <=3D 128 bits.

> Testing done with the help of Claude (AI assistant).
>
> Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3
>
> Fr=C3=A9d=C3=A9ric

Thanks,
Ze
