Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012425;
	b=3kkVYTfUDdX5ldClx4aa+5A0VJf5etmgs5OMEcc90Cc/3GgcktkaFitVDPRMax93rFz0
	 EE+rHZ/qqKQIo97oZYXMl37VuBXE+cnWLCh2wp9Gdb3lm7Rcru7tSElAGERPQuJWIiB34
	 ZZxJWw3emPYH9yVrQyokAJqVl2jD+akAPNJuUi0qf4NCuuTGc1hmO5oVsaETwSvgGHnYA
	 XRbcFwIai8bF5ezyZay+j4hYhOMT/PB81FbjyFQWW/fWa/2lvBfJt5d2mBq8/hsJuHbmi
	 1gdEHwl2tkFvUuO21tLrWEijfejhfu2goFtBTnXbUlxAJMUhdxql9qW4GDRiYMWyq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c3oykpVxhkNr58yPmTEIGwQquTOLTpcCXMEw7cIrQgo=;
	b=4fAIvObH9wxHgdG50fEm2QtDObczC2eQJbGmY3ds6i6+W85u+tmgECnmEU4clO1KqID9
	 b9MIRum0Wt9bZLLXubfPoW2vW2EdHMORI6ol6K2d4SlBK9Atb5Q7iH7h8HGlXakfK2uFq
	 9s6DJ1vejdIzsYfCPGBNKTRaTZVwoeDGn63F4nYKsmRy/O7nRK3VMsvoQkpbu14vbafaW
	 URs4MXdtt7qy7vT0D3a86QubYId+wBxM0ADQEAXbwV1uWy6wc1kPbe+1wyF0HFLCEXHhz
	 wnCT22czYCuB+QiLbwclrUpBUXQPNGkflJkpXv+aaJ4H3CZuFJ3bZY0UzEsGUtmBwFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWcq9r6h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB02606A33C
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 07:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB02606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZWcq9r6h
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qTkA1631299;
	Wed, 23 Dec 2026 07:53:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c3oykpVxhkN
	r58yPmTEIGwQquTOLTpcCXMEw7cIrQgo=; b=ZWcq9r6h98Q6WewDKvsD+9lO3u+
	4FfDuaJ9QF6CMVtTXt5JCb+rOH8ZK9CRRV2WhF8Tfzy6qHt6Elg8fKpCPp2RlHHV
	C45SjxAJK/7GUuc8SQWj6tFBW+6i5Rd2MbtWm0LFOnHSCPoFoCnoHSi2nSTpMfx1
	M8ZLCDXsWETFWY807d5idcYsSuYVACxC7Bs9+smkajJcy9/tty5+KgUSHj+Eplh4
	qCwJq+/Rrw2GHEe05t71naZpRUtNhyyiUZUQec3T8AGD03n9hzFPXaZVfVkusamp
	WospJaq34NQcGxnC0+Z7NylWBvmjhr8xMvcOCHaxcbHl63cJTRIpNsHVVXg==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb33x4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 07:53:34 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7rVSF2473518;
	Wed, 23 Dec 2026 07:53:31 GMT
Received: from le-cd01-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTP id 6BN7rUIT2473509;
	Wed, 23 Dec 2026 07:53:31 +0000 (GMT)
From: Jianguo Tang <jianguo.tang@oss.qualcomm.com>
To: zong.li@sifive.com
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, linux-kselftest@vger.kernel.org,
        linux-riscv@lists.infradead.org, palmer@dabbelt.com, pjw@kernel.org,
        shuah@kernel.org, Jianguo Tang <jianguo.tang@oss.qualcomm.com>
Subject: Re: [PATCH] selftests/riscv: cfi: fix $(OUTPUT)/cfitests build rule ordering
Date: Wed, 23 Dec 2026 15:51:49 +0800
Message-ID: <20261223075149.413330-1-jianguo.tang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204090228.3304832-1-zong.li@sifive.com>
References: <20261204090228.3304832-1-zong.li@sifive.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: czHk3aBRNHL9ElwS6MJ53FlhgreB1v72
X-Proofpoint-ORIG-GUID: czHk3aBRNHL9ElwS6MJ53FlhgreB1v72
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOSBTYWx0ZWRfXwwjCCPSzE8qU
 ZtGjq346XobKrkPGMCc1f+aTYwBRUzVj8/dWURjymqd7TIhAg+4al9TQWQCT1sPcooPllKxayis
 eC8gn7CdUPON8LLk2xDTK3H7hqSS/kk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOSBTYWx0ZWRfX4njtCUrwS1F1
 OhoC/bIfDtWF38FqnC19tWQsFuBVePIGsd//L/l8jWFXV/Kunkh3/A0VNG+V7G825HCbglOxXbd
 tATw2ftVtq2U08j+ZaFfqcN4FRt1c9bimsrTimTgNZpLQA0LLsmhE3s32qkT/PnL408JeIMDMvQ
 Y8RYnNs3IquZqg/R2sA5UdvpDQCx1xMxkVwcpIGHYUhYEDeTcOnE5XGUyaZ738k0WJp4DF+y7gK
 SsompY2gjB22z//CKk2IcgvwK/CDfaf5YhuNq53dpOuBOrl855RTpOPDlaNGMcfTI8DHFnLObab
 FgEJxz+Gl5efNzP4Bd9ID0fwhFevrcBfigGxvsi/Ijeih0uNqjrYEmgkeDdxLwyNHTfGbZARYn/
 gFUbXPsvg1oaWvuygKe0k/ir7128nIBU5oBTtCsMxVC4ka52MSEhdfb+HpMuJLsTm9LBLQW2xYd
 K4X0bNIpEAaI5Je2sXQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b7dff cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=wYPYptQFPQetAnVeGTMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230029

On Fri, Dec 04, 2026 at 01:02:28AM -0800, Zong Li wrote:
> The cfitests build rule referenced $(OUTPUT) before lib.mk (which
> defines it) was included, so $(OUTPUT) expanded to empty and the
> target literally became "/cfitests". Linking then failed with
> "ld: cannot open output file /cfitests: Permission denied" since a
> non-root user can't write to the filesystem root.
>
> Move the build rule to after "include ../../lib.mk", matching the
> convention used by other kselftest Makefiles, and capture the
> toolchain CFI-support check into CFI_SUPPORTED so it only needs to
> run once across both sides of the include.

Tested on v7.4-rc6 as a non-root user.

Without this patch, the target becomes "/cfitests" and linking fails:

  $ make -C tools/testing/selftests/riscv/cfi
  riscv64-linux-gnu-gcc -o /cfitests ... cfitests.c shadowstack.c
  riscv64-linux-gnu-ld.bfd: cannot open output file /cfitests: Permission denied

With this patch applied, cfitests is built in the cfi directory:

  $ make -C tools/testing/selftests/riscv/cfi
  riscv64-linux-gnu-gcc -o .../tools/testing/selftests/riscv/cfi/cfitests ... cfitests.c shadowstack.c

The CFI_SUPPORTED check also works on both sides of the include: with
GCC 16.2 cfitests is built as above, and with GCC 14.2, which lacks
Zicfilp/Zicfiss, the test is skipped:

  Toolchain doesn't support CFI, skipping CFI kselftest.

Building through the top-level selftests Makefile is not affected.

Tested-by: Jianguo Tang <jianguo.tang@oss.qualcomm.com>
