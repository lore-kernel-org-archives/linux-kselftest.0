Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221581;
	b=aHLrhhX1gG2BLGKt4N8bRwAlhWSvAv541jOdQWU+28moo2Rd9egD498uQWJNZc3yoNtB
	 XL5X9p93lFfzd9MM5Sm7H+ay+M5L3rWQwYaupuidXwhkAWHD6m3AhJ84lTHKLPgME7Eg5
	 KBQdvRfC6VgL6YKQLICcocrLR75UcYufLn40/sj7jVZMBIK+H4o5mW3XwPQM8LFeEibu5
	 uP9BidX/JZWxdzNISs59/8qvyzB17fu+Q5avD5D24MD6c2Blwh1wO03DsUI8HxGicMh7s
	 SmNSg4/1ieCl33KI2nZhgpjIKmdEnB+qYBTDLPSs/gmJ0CzQG1WBLC31yiKsZCImorw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221581;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jgF+DEUW3DMXreSZa4ucasjiaSP/vEJp+TTUkGrbk+Y=;
	b=ghg0qVqH1ii/bM7wYIy6UEByy72aF4e9LNTNyubR3ihpOm6nBdudZYJf1l1g7MB0Iipx
	 jYyj++2aOP5io6L5QvFLP7fmgicgDoNXaIMW5fxoWjBQYnO0r847FxTcVC2rU82CUfHqC
	 KOX3Qq8zs+trKzSIomlzIM7sLuL7vrxNycfwHr1sgccQrYN4eVxrEOKGN0bCqT7zQr2tj
	 uPlncgI00w4oIrJtQRJJ1qmCHqpkTEh8veLt6UDeRCcfM9TMaV5SJaE/ZivP4ps5lqzef
	 U24w21OG1k2fZ3g7zKYy/LD9LOj5ujEKdr/2YCBneGiqWRvxiuzuhWlM7PHq4P6IYxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCiWrDe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA883606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 04:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCiWrDe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB43E1F00936;
	Mon, 14 Dec 2026 04:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221581;
	bh=jgF+DEUW3DMXreSZa4ucasjiaSP/vEJp+TTUkGrbk+Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GCiWrDe32jNBx4uOBssbcNxRT8j8ykRwZhhoy4Pi4MfpQGyLJQOaxQN+J7IhPLp5L
	 SET0qN/XDgN+gZU/T3wBuFDbHmDTbTqbrwtEOYf9JMhXNDGLOo1NGcj6YeU0Y2eiZh
	 NgL1YOqgy8wQM4OOzPhEKDHz7OdVy/SoTrHSFSPz3koihObq0jE+gbrquhYN8LgCGj
	 p9KDnTWERIKrYxXYuKx0xkuwIp9pqqCGyYBN7m6UXXDQ4AdxkdGrog9y/1Q4WEUwNW
	 XzvHWe3aDmh1JX0OMlHpkiduz2MTfVptxneqyB1kDr+9qZ757m9iyqJT4ZielNQXHf
	 VF09FBFT3H+hQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: pasha.tatashin@soleen.com, rppt@kernel.org, pratyush@kernel.org, 
 =?utf-8?q?Nevzat_Kutay_Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
Cc: shuah@kernel.org, kexec@lists.infradead.org, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
References: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
Subject: Re: [PATCH] selftests/liveupdate: return KSFT_SKIP when all VM
 tests are skipped
Message-Id: <179722143591.970686.6686248131890866498.b4-ty@b4>
Date: Sun, 13 Dec 2026 23:10:35 -0500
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=421; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=p5kXB4Rh8QSbxJ/+6oyU5FTCwZCdLYTABeIFAzJ0T2w=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2zL1LMlLvj2Zdu363/l647sTXFfMKXQcToJP
 obEy7bMBlSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9sywAKCRC7dyhM23N6
 3uiPEADBzqr7nbUB3p2tb+umu3z0yjFejZN9myX2ZHtvyFZtYpOBSXJ41ccT+oPmLwaOgjUvVO4
 u4Qcfozohfoj8OPZF6JoG/HP8hzKb5VJiA3DlO/3S0AMa0xlvb4b+MfH7xFx4PRugiOx5vx8ieS
 FlmqJ8FmUmFK+2ms3P9eOCX9gh0bf5Z19X0fw6Jju8DH+ldr9yoBmG/SitgWZeQUsQwItY0VY9f
 pIifRRosGuNWqGcFP+qRWlngZWqu8kQBnIh7Csr8gECVadkdt3lRRZ9pS6FRPA1zisTrI4YuwQg
 UONGXerEvsd3IRy+dGEVM9tSKaBhp9UErS2758s6+5dhSBLU9x/ZsGtxkRwVL0lbMW0mgqFigW7
 jarIFBFqbxlbwxJ/oZ5YHcaP5ojefa9l5o8d6ptYznDk3DTE8/9vkbTjsJT6GGYzAFp8LVSUjCq
 YKKblwJ5vCsFNEpAjtTopukvs4pH8ahVAWA/03eWc61tW5Dnbv51Fww95QCxoe7h+m7c0391a8d
 8rjlHRji8pKFN1ot4hOqUE58WWxxSQ4NeJ0Lst+DCoSxrbXNr+V+aHEMaxTBTSykW1+/IM7U4HA
 mRL+1jgmb7arvccKuelm0ICBUtb+EKkjvzbg03Hw3dPumavACMYFseEoz5sv9O6MjiRMleleD6x
 rZzepETmDma7TEg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Sun, 29 Nov 2026 01:01:30 +0300, Nevzat Kutay Aydoğdu wrote:
> selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped

Applied, thanks!

https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git/log/?h=liveupdate-7.5

[1/1] selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped
      https://git.kernel.org/liveupdate/linux/c/d6fe0b866e87

Best regards,
-- 
Pasha


