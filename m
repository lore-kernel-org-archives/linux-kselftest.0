Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785414;
	b=YDy5IYzBFmSrfSZUgn0Jws84oPQXXOetJ2DCcTANuoaDvbSuP9dc8nD2Msd6eW16kCT/
	 bgYT1EhUyKxUtXN+qDYurCKRrSLO0o32q9ZvcG5KeDi5ZC7neeZG8tVhHikwfK7Q0djJS
	 JuhQFNh+Axh1ToXxNQNC7EkAd/YBIde7qh5SB27tEqiEeAa9udTVmUtwy0aND1T3s4Ehj
	 1mDHVyzdt2q//EPsO3kOoTlBPbboyIrOJQ5Inm+v0QLcMExTlVuncPcumEYJgQp51B5eE
	 ghJgSU4XfxYsgDuA50o7/OFE9PCwU5RIucZnNbNCO8VZGcRP35HVTu+3PovWCV0oF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=WhWXCNGExH+Y0m5iVJ3jKqI8ubrmvyIpBLOzuQUre6c=;
	b=a16f7gBvCMQlRHjSAk0hHFXWoLfeqlX49KAKq/S2D60n/TubdPRqIYK7naEDbQ3JCOox
	 kY33WOjj3jsU2m4Odm+uECFTu084vdtOqjQ8MT9ByWwS3elKiF+4koIeBZRGzuFdLWQkw
	 cXkQReR9rvL9fSAnIY3U2GPDayXl7uxOEtfPHLXH2AXj63t7Rb09NurG+iXak0W+JQ+eO
	 blr2Vb3lYJAHHPPneeOlD5bNfuA1kkNvNvX+Grqm6HNioOCWLf+f5oihYAxqYFvq/8s4q
	 22zoqXP7L34yA5wdhLRnl9RIbacihK+3R7IbD5U8VzGmD1ndeqN1FEsR43AXHlD6jHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eaYTmk81;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C76606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eaYTmk81
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso578479c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796785413; x=1797390213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhWXCNGExH+Y0m5iVJ3jKqI8ubrmvyIpBLOzuQUre6c=;
        b=eaYTmk81MxikUmoOYdkyyzTffspxhNGrAMCEFEGkRCCbmpgPSzNUG7hKYKYDvd4W7F
         wPbHHwF2Nc944Glf9hhdSlb2EZjvmQEYgK0GpX3Ftf66a4rV0LDyj3sIGTX1XABeQVC3
         7lEHZM5sDkkL9w7rlkq7XsFNBumfoVqI2W2ZZ60dxAWNiB8kM10LdX4LSEc4idDQbAPk
         BYEodUe8+sJ+L9CHKjV4eGZDKWWV4yreoBXB79slPSmCAuSxhAs1/GgUdShPDis5ocwh
         n8KMM9igvKbMGVktt6ppKqV+ApIEV6Za+qMSo53Yg3m1Tq78xbTBRlXGzo5Xyja67l5D
         LHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785413; x=1797390213;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhWXCNGExH+Y0m5iVJ3jKqI8ubrmvyIpBLOzuQUre6c=;
        b=F0sXUi7dNEzlxnMqR4Sj760+J0rPVLPF+mcoq0/WMxB7/kWLsjPW4B7aEEQEyGSxlB
         UDAqshCwn7fMwqMJOVDp3FXNhNrmiZnOt5SZ5uCYid/A7iKmkgrhIHHutbBhrP3n3ABs
         jIeID4qmppn9xluPdW/sPK+XWvGfS6xJ95FgAond84mtpYr3iObq3IEOWO+mGTEhZ35M
         NGxrRqDNWHjrSJb902o5pKE9yCCQn6QjeDShvvHcYS8kEHkcbbYNFeghGbiJwJ3h/GIF
         vzbrMG1+Pc5LqkbpAznYODMiI3E2v8eQcflFyA25PpKwZ9f2v8gjsF7EDbcN52GkzG5O
         z4lw==
X-Forwarded-Encrypted: i=1; AL+hErFtCZBSrltzfp/L88eGpIuCS3Uwcu12Cycy70pdv8AbYiQfh2uCXoXOXHa0Yx4n+0+LGHF9KPz9YIa8ULOiz+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RBPENEgkdE8hjGSOXXxdRMcBkahs4gqu6HlB3Yym45/lHj9/8
	xWNR96HvRvSMcKDM0sEn7ExJ6tH5RZLU0iJzxRg8eckuY5iRYGxBChqerrKErWHLeg8=
X-Gm-Gg: AZFdTZc9RPErTKfoNbSEtjak1TiEe70IIw6Hak919NEnOK+nqW9HnpmsqzXZcM664Vk
	yVpQHAf8p5RFlvh/fr786QHT9QTMQot3WtDAsyoBIJM6YNciqLt0NZHVvfMaMnij61HoasHy9g7
	Xboq2+Jh51mgNDkJUSTOf53SO2a29sSnrPmfKzUkjYqftOqv+3xUjWwRrgOCDjif5p7gSpQYWDa
	Rfvp17pkt84vCpLGtjjf9IYpnG5VzOwmXW9v3B5Y5Elqr/6wl1pZKOr7nu+/cr3ispBcbeymImQ
	gcS7o8ftO/NUbxyDC5b++Y2GWiSYAD+7CK0KxsXtnf71MpO/X1s9yLGbfKESPDPK4gcM1KPV2u/
	64FiuYFK6ZIhC/k+d1RBdvT9GDDftFXMq6NfKGpbuzzqG/2Bq+V8uMzsWBvg/Ez8SUcD1ixa184
	0lkJc/q20k6Qa/WBC0IrjjA6c8vgGLLf7G0GcgvoBU5Oe2E03KzQTbIrRAOJEh3tSPaRUD6LYEe
	HZBxVqbR5tFNLGfJgj0e4Dr7g/rP0Y09o0l8SzMD3zznzoW6tDJp9qJ+mdO/jTTqVCLY7pQAcnG
	KXS7mfsiafYIE8q5KEgOskpuntmllCNjaU1bpXu5IwjgKtthR2uSoq3LgG9n1mxdCVjO4mYcR/X
	lSJV6AUdiUFh7eFOlisBnyhbj6V/RuZnnqR9453oOelnWSscLpzOKcnYUMt6wyBbkxtK7Og==
X-Received: by 2002:a05:7022:b1d2:20b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5fe6fbdc2mr903515c88.4.1796785412802;
        Tue, 08 Dec 2026 19:03:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm3130853c88.11.2026.12.08.19.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>
Cc: Caleb Sander Mateos <csander@purestorage.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
Subject: Re: [PATCH v4 0/5] ublk: fix completion of short READ/WRITE
Message-Id: <179678541204.9288.8819970128713978768.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:03:32 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 02 Dec 2026 18:32:29 -0600, Ming Lei wrote:
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), a short result from the ublk server is ignored for
> WRITE, and for READ on user copy, zero copy, auto buffer registration
> and shmem zero copy devices: the request is completed in full.
> 
> Patch 1 fixes the kublk stripe target to commit the full length.
> 
> [...]

Applied, thanks!

[1/5] selftests: ublk: complete a striped request with its full length
      commit: d538cac22813541df4e5fae129b35e20f51b7975
[2/5] ublk: fail READ/WRITE if the result from the server is invalid
      commit: fe48d1a8408ebc48459c864597533d7841818507
[3/5] ublk: don't complete a short request in full
      commit: 2dd900656b484f73117d7dd56e67f5ab7ca2f100
[4/5] ublk: fail a short zone append
      commit: b5c19891e3117809460b16a82a2bbc9518d8ac53
[5/5] selftests: ublk: test that a short request isn't completed in full
      commit: 5db33d25592c2761e072637f274e1e1071190ca0

Best regards,
-- 
Jens Axboe



