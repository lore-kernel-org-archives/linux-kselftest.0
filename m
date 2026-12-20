Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778497;
	b=G6O9Xk62T6IfOplgEtWMMGFnpW5e69/UdN6wJRc5xYaWLlxD53mduXSaXMAolDVPphrq
	 06G4kNtPSgQmKbrmAKMltPBg9jLPuJFy5cDIG8qetwOXO9LKRKHaj7jkYZZ19ytEErV40
	 kZFBhuKaaadAiA+l3FPB+Er0h+uenlFg0C2Mn0VQyYLqPIYMh6FV2Gpcc5z6DIRU7nYCc
	 ADcAvIG4Ep6FBp8pIx7litVFA5dAazyMjrxx2MxyKmpRCNvKwhSXaKTpnbdMv/WE++jCW
	 t5ZlbAg9YuPOiFAVajaoDdmHaFo15t00sI2m/MPVmHNOVl1wCjLBJ+fi8z+JGn3qW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778497;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jPuwify1Wo+k5OV51KAyUZT2JPZVmPh2Jta7kj1WRO0=;
	b=DkwtqRyMjo7tUr/8N8+o80wguC2u/JR/dt6MpRxu5roGDz5ur0Ug+tXnmE+E3uATsbiq
	 1D0nJ0lEIPvlSmO7c4AHOBoa77CMrYeWtf/LXc8G6F9uB2bvXAE5Sv4tZITF/VmONDvwm
	 p/avOmM4weq8i+aeTjg/tbiX2BX6nRioe9C+cdbyvRrLWofmU+cPjZ0WuioN3Qukcv0wY
	 /nlHYu/rMVk4tPFcbL2vfPUioT7E3Bzv3fuSvP/3b+j1CD+VHOLY7TlWNqD0vfNCJm1FX
	 WTMzSr68U4rgbdTRfaOYruVjEtJDJl+bx9PvwmfHnakeT63w+gOfCY18wTSyj/OnJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jd0elJdK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A531606A32F;
	Sun, 20 Dec 2026 14:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jd0elJdK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994D51F000DB;
	Sun, 20 Dec 2026 14:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778497;
	bh=jPuwify1Wo+k5OV51KAyUZT2JPZVmPh2Jta7kj1WRO0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Jd0elJdKaSmAaC03i5wvEFQVW5W5mK34PAF8RaCJKS25/7EsF3j3VlwxsXrSZB9Mi
	 14TtoI/UTMIFHVp8oa7GgsrKKB209cPjvuHSVe01FFgtn1dHmppYARL6mBVbaSfrYz
	 VKXc7MTq1y5VNE9Bp2g+W4UHr13gDWSqZzTh7GTfXSr1zNB9cbZocC0NAKtkcWojA+
	 fWY54Rb4d8my+LNLWsETG6Ee/YqNUAW0nbOWtufnoYzaH6ilww6NKenzpxP38GS65J
	 NE43x+I9vRQfIVjMovO4YwnZRK/0RotxAvW5oZkLTi3WYW+1PG1YRbsnifkwo2Cwg9
	 XKjD003eYGCKA==
Date: Sun, 20 Dec 2026 06:54:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shawnq1@163.com, victor@mojatatu.com, ycheng@google.com,
 ncardwell@google.com, mohitbhasi1998@gmail.com, tahiliani@nitk.edu.in,
 lesliemonis@gmail.com, vsaicharan1998@gmail.com, sdp.sachin@gmail.com,
 gautamramk@gmail.com, david.ward@ll.mit.edu, vinicius.gomes@intel.com,
 vladimir.oltean@nxp.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/8] net/sched: do not commit a change that
 fails
Message-ID: <20261220065456.7600b46a@kernel.org>
In-Reply-To: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
References: <SER-FAOP.v3.r0.20261216075206@mojatatu.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 08:31:48 -0500 Jamal Hadi Salim wrote:
>  8/8 selftests: tc-testing: cover failed changes that must not commit

trivial conflict on this one, please resend just the test
