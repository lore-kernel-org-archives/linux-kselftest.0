Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892009;
	b=qZGfehzB9OCq2zgnBGld17i6kbvnyzXY4HHfkd9V/WT6b7LcBMNZA+pURAPk6TCFmnnX
	 mYdLSRZ0lx4TaU7PRn3Mip4WyKVdEYd0pwEWwSKFD0pcRktoZvB59XKAji+8XaJjPciPE
	 6mfyCBrwU/4OcjPxYO2ZtjQ4BxL0Hn1Kydo93UFtgIM2riE77u/60SZkBdNmXIMjdtpEK
	 d1nVqjm00Kp9wmkSp4+VZ+BjDf4xXKvIVeE8VuCdNO3hhi4kOnRiUyB43Oex2MEFm0eSC
	 jhBjxxKmIqrWKhu9lfnrhPg9DXX0ruQcaAeGOmUm+bKmFssxXnWOkTyZ1S8co8GGPpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892009;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=crdSXvcSYZff65xpo+xJuzsF7Jkr/2Mi96cTIWzJJ/5wVlDOZB82ysOWmcbfX5MfVWIy
	 3Fo9yRRheDWb+YF1/Cp/u44OOl1kEKtV/o5xJ/WSe76qsPnMOtN4HYJib/T/v8uTM2PCl
	 blSroCJRWohxAnUW7qmOLz9l2WX8F+DtwV54SzixH4gIrJzRLkJawbsZMemtCdQtvKxCM
	 aLLDyzjGT2ihKiQTha3mHvkO6gXEK728Q9itXS1/CUFkUR5C5upL/fsJj0vzqM/MK3DvL
	 fjR6Btu5T+3U9tL20fH2jspT6+ZAISKFbw68DrMIW3n3IYSq27z3RiBQlKiB8Dp1TxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=CllXocBF;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=VN5geJ8f;
	arc=none smtp.remote-ip=23.251.234.101
Received: from e234-101.smtp-out.ap-northeast-1.amazonses.com (e234-101.smtp-out.ap-northeast-1.amazonses.com [23.251.234.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8632606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8632606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=CllXocBF;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=VN5geJ8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796892007;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=CllXocBFIko24aFWTTPsmoJfmNDB1D3VvHQTuCs1mPaLNPms0v2nlV+A4ETxLjhX
	I/TSV1nsw4T3NJZoPJgUrh25LufuXc5pu896E4/8Lw2jHa3wCwzSezkMas76fZUH53G
	F+RzfKf74QMaOQ/FRpaBD4cHM8d5JqgWa4/PMKQ1WLBl2qRozHjMzgmzS9J68UwHne9
	1wSL7kSOpkU2WvqzbO8rkE1un6oeX9E7j1sADzd8CkBwXu3jvjNwNXgPmlWefBSaCSN
	oka4bWnM3dNNfmcxGtq9HBK9k6qWbJIcDoctRpBq7Q6dKg5QMt4oQpFx+7t3kSrS2b5
	Ue1ICf1A7A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796892007;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=Pi7KRFuZzEV+Gz85/mmtAvlAD9FQj0li04DXAdA7p4Q=;
	b=VN5geJ8f1s6opZ957gVfOVDLjL3M+/RieHa/WllDwPwU+qL2RqDcgvsUJ+WR+ebJ
	58V3gzQeUxKnM5yMz428HnIV2KyjYPAa1Ld70BEsr7IU3/5CdxCIl9YzaV8qgsPuu+T
	m017/0ftBVNJZ2Fxt6TNfutMkG7cZqXejvJIdIPk=
From: Customer Care <care@chinamailservice.com>
To: linux-kselftest@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8B?=
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f1c1c06-6bf6563e-6df3-4189-be21-66eaf3659239-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:40:07 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.101

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8C
