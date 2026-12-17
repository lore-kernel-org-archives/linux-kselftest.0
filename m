Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511075;
	b=sGlAxpMZT1GJxLxcnPgh5aA9XNmrYr8IIxuadWSuyEPuaUHHE6/2r5UsP4D1gbhcNiVo
	 y2va5pE87kTnhdiSpYiiaQNQ2Tpiseg+Cl0MLXzQbevi3zQzX+pYY9CedHKhUB7eygCYK
	 7exDHNW5okMBO+YEQrYH5Q5kwTy412oVhR+2RrvOHU6lKbrgZKkeaJYK9Mh1Vi6RZAMyU
	 JONJMd1j8xEbyTbrx2N1nR+a9cM9tTrmcMcqgDWQMtf7cqW2Go4Eg8tWic2vmv15Z19W4
	 qNUyscpV/PcINxOR7mAkgp8LxV+/DoMH5tgCQfvhtha8G1gRYGc2P1sTl/adKztcZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=gBuyG/ckusYdJm/7UIF8new8hSJpgq1AgmZXq/oKYDf+L3t/sMRYoLJqm8W48B3ne92t
	 vGcUdRJoRauug24IkxBbtcL/fOTe10wIM7CAbxcJVYY24eD28A9M24LBGrMOaj+JseVbd
	 Xs2HCJXZOYAZllvSP7+EIFWzLbdJJ+0lI1DLj1JFj5dDW87GfS5MFVFSloVUqT4C+0RyL
	 RQ21g6G8cwJ14y72XvcepoAnjEldALY4I3rJyaCX7Fy3iPpN8S3f6Elm6V9GkgRYRZeev
	 7L7APz0K7OGK/KblP7OVlcFzYa0wQ09mbu5/B30ZqV/q2OvuMcMXqBfxqN6czFErwHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jEUigvW/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF78606A31D;
	Thu, 17 Dec 2026 12:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEUigvW/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BB21F00936;
	Thu, 17 Dec 2026 12:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511075;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jEUigvW/6jwQQjQEp5mSniEoFP9WNWxDnM8Twe9AN9qrclNcVuMlkkJu3Uh/kndQ9
	 a+dMH00V+Ph+63/XR2IIjvYFlhY4agPdS9MasD2Z5qyDsKioqOM7Ykhd8XdafT5NF/
	 uXEjz8N/UFEyiZBBYiZ5+GMn0LLQis8+dW0glmj+HAlL3HoxFnxKagPAQrcwe14mg+
	 0LI8pRSOQI89J1HINYpM1ZhCJPguOd0BVf/6QNRw4oVjJWSfkWIc4hw54FGaQpCh41
	 +3XYIM0pUZ55rYEWFhLZ1szvg2r31m9gtAY7aLrT4Iyv3559HxbwzSJGeKFfHPvYVn
	 5q4g3LOoo0ymQ==
From: netdev-bot+sinfo@kernel.org
To: Wang Liang <wangliang.w@bytedance.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net v2 0/2] vxlan: invalidate cached routes on learned MAC
 migration
Date: Thu, 17 Dec 2026 12:37:54 +0000
Message-ID: <179751107450.3303.1679504277940308387@kernel.org>
In-Reply-To: <20261217122929.38361-1-wangliang.w@bytedance.com>
References: <20261217122929.38361-1-wangliang.w@bytedance.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
