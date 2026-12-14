Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260300;
	b=jCXprgD5mfNzdDEUdXDIgnfJS/V0Mgq04aZIro06VoicOF59r7hk9sLV7earp4TN7iuk
	 gSDhoqD4fszU+A9F++APhv8E1PXQWYlhTQ5DM9oUNOSggbGuu5+RNQ1p8x4LUATnBoHfX
	 sT4kN89lPtAyRhpNCiDNzJh0XGvG8MenwmBWqDwvnpaEqg7jNfnt/8cpJqH+UcWNpzDz3
	 nw4qnTkDJLwbweaJeQ4gnA07l08N/U1SzAaNdsCmZBkSYljymiMN6fibfFlsqzDFOgrlI
	 bt+mI8OZpzO38y0n4fV4IUx0PrrZpeTdBb/7ak87g+xQt6tdBtiIXpC+9Vy9bRCa57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
	b=lrr7yQa6CfwoEfIZn1beOhQfeS9ftfqQtIfG4z07uOP52ibS1KZDahmn0+3bVHFJ2pnq
	 nT2IbArJ1DUZZrypiw5RCljCMj12tQUPhyYiVdax+L3DcePo0WxLGxg6p8ypAlEmpuTX6
	 0dDBJCeoi2jMJC9sFW5FWO96LP2iLb6XXHRHiTG2Q4mK8I+DQErEwMJ445kzVUqlTMzqX
	 DtxiZ2lBHacqCI0k2KFYtyfDXBr2hlnXixNW5I7CTl/n+wMxR++PRL42Ko5+ilMsGpQBu
	 z7P4MVpkDVsFNdjQldvU5VWQto+7eFanC50QuEl2gw4pb7hLUChY9sB4KVlr1Bnh37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/H/tjHr";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CEA606A32C
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 14:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CEA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/H/tjHr
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so17626045ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 06:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260299; x=1797865099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=X/H/tjHroE9G4kN7gbCGLjAK5dz/LlK2VzLSYXSONmgP1yYXtayWliAvN3Of2/ZmTq
         wbCbVqC4zUcmOqxi2u1benmIfcHcLacc8kXzaIFx5o/v6t1B7T4xpD+DVkG3FLh42Ybv
         Ann6PdY9IhJpU0n1VQZB8pr2+hp2NZgKbJBKobxmk9uWvp/rc/2EBqRELlBwTuep85ux
         UMvM9z3NiURRJGvz/88CzlfQTObsNmdLJig9RsW8XgysxUbLgNQWmfARfwglUrmzdROV
         kwwc9jFN5H4X5wyNTfTgVWL2NPLULAzz//PQosWufJ4qPxGWVwSEegNuy4BpoBapvPIQ
         poqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260299; x=1797865099;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gx30Q6pudhCUqQd8jgGRAUgPSis4DQV0TydKlXI5x3c=;
        b=1VT4pTqXP+Kf9WtmavB+mjE156+7wF9wk7aIW2zMV32uCUk6v3Q9gMV9Erqq2MbAVp
         n9IxrG7icS9H3TM8pLFhhblds96eADP8JQ5Q+Z8HN3CZnXzkanV2pbsqgy0/fzNc/pcB
         W2hFzBMWlwQdNIzl6D7EkoNDr8A5+GAAfldd3vW4DStbwIjJX2z4kYmVr0h4s1qHaS7t
         sxBYurQrgypUi9Hbf0zcYKoBPmJvjoG07C4xk31CwWZEpWuhzxaUUeR4DjOxBpKKZH8b
         SI6d3o1vGj6pynHykznQcRuJxSNXANhz5HwOeQMpKMrNmJkfV1L4ew01/1jqG4gmrxGh
         nlqQ==
X-Forwarded-Encrypted: i=1; AL+hErFLybhMGCL+PLRgUwcE+hUiRDBteW7/YifD5C//IJ6EiVf4CtxYTeFhxtbFno5fEjtTVlXXi+R8glTK/hNQcgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7wWMqvTxk9qndt4OAF+ssnB4f5j01G3rL9dtU8CU5WiTULSM5
	G7v3tAp5dG0LWcEY171T+IXRCyc464gZRE1Q4cHChVR6tXrVcRf7PZw=
X-Gm-Gg: AZFdTZdJPabiWmD58FPUEeOD7n4zYEAvW8bWfQj8nMZax8iCd45KPTvjWIokZSbu0d7
	GvCW8g+R1LZnIQvHtTOvYsGzKInGUXl4cVC19IsQZKB4DL50rQW+GoTlnejEKLTzwft3N5xlxp+
	j/dSIKhI6ZO+I0ndDSMsNqVkcmGNINyH20QvNKXcMbAkGgpFY8wvE5C/WY3256kJ+Iwe5fAT18w
	QEvOW8Z7Pn3YM8KlLczArYWcfvcHL70aYxxIOMDVmJNBketjzMXYwOA12D7H8hKtqjXis2ec83v
	FML52rG7H79tCst3Mxm6H4NYaW7xOAPnu/CLnLG4xphZVn/+6Du8trbrB2IuPYO6EThEkHRXopF
	kKcImlUC2yIp/t0uc+J8CyuHEBpQgUOd1/xxmLFCYw6lsfqvcK280QeopsRrZzGby2qv7kCpdV4
	Dl1e3YvVPR9B47D7ns7zIuSFA5phwCxY+3FUXtH9Md3IvCeqTWeGLFpKrsqLwj4lnzPs93GNQUw
	4uJKSlPpMcMXJq5KDAtTl1p2fpk85MVgfg3ygFIt9xiOIAblQDbMAeYfIEW8EAUs67LDn3lra2E
	tSUuXpTpXW2TCDRcXF11OvU=
X-Received: by 2002:a17:903:1103:b0:2f0:4ebf:84e5 with SMTP id d9443c01a7336-2f4a92dadb5mr55653625ad.45.1797260298790;
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:108::ca:1ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61401sm48565535ad.3.2026.12.14.06.58.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:18 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
Date: Mon, 14 Dec 2026 20:27:37 +0530
Message-ID: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179725916162.3136.2291633406072185535@kernel.org>
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com> <179725916162.3136.2291633406072185535@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] Running the new qrtr_endpoint selftest on a board with an IPA
>   modem resets IPA's record of the modem's QMI state, and the patch puts…

This depends on the ipa_qmi.c fix [1]; please apply it after that.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com
